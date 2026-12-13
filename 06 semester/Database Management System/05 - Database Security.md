---
subject: Database Management System
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

# Database Security
## 5.1 Fundamentals of Database Security
Database security protects data, metadata, database services and the infrastructure through which they are accessed. Security controls should address confidentiality, integrity and availability (CIA triad). Confidentiality prevents unauthorized disclosure; integrity protects data against unauthorized or improper alteration; availability ensures authorized users can access services when needed.

Threats include stolen credentials, excessive privileges, compromised applications, injection vulnerabilities, malicious insiders, accidental deletion, insecure backups, misconfiguration and service disruption. Authentication establishes identity, authorization determines permitted actions, access control enforces those decisions, and auditing records relevant actions for accountability and investigation. These are distinct functions.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["User or application"] --> B["Authentication: verify identity"]
    B --> C{Identity verified?}
    C -->|No| D["Deny access"]
    C -->|Yes| E["Authorization: evaluate policy"]
    E --> F{Operation permitted?}
    F -->|No| D
    F -->|Yes| G["Execute permitted operation"]
    D --> H[(Security audit log)]
    G --> H
```

Defense in depth combines controls at several layers so one failure does not immediately compromise the database. Least privilege grants only the access required; separation of duties splits sensitive responsibilities among different roles; default deny means actions are forbidden unless explicitly permitted. Minimize exposure of sensitive data rather than relying on encryption alone.

---
## 5.2 Authentication
Authentication verifies the claimed identity of a person, service or client. Identification is merely stating an identity (such as a username); authentication supplies evidence that the claimant controls it. Factors include something known (password), possessed (hardware token or authenticator) and inherent (biometric). Two passwords do not constitute two-factor authentication because both belong to the same factor category.

### 5.2.1 Password-based authentication
The DBMS or identity provider verifies a password against a securely stored verifier. Applications managing user passwords should use a dedicated password-hashing function such as Argon2id, scrypt, bcrypt or appropriately configured PBKDF2, with a unique salt per password. A salt is not secret; it makes identical passwords produce different verifiers and reduces precomputation attacks. A pepper, if used, is a separate secret requiring secure management. General-purpose fast hashes alone are not suitable for password storage. Do not store plaintext passwords or reversible passwords merely for login verification.

Password authentication should be combined with rate limits, monitoring and strong credential management. MFA is especially relevant for administrative human accounts. Service accounts should use managed identities, short-lived credentials or securely rotated secrets where supported; human MFA workflows are not automatically suitable for machine-to-machine authentication.

### 5.2.2 Other authentication mechanisms
| Mechanism | Principle | Consideration |
|---|---|---|
| Certificate authentication | Client proves possession of a private key corresponding to a trusted certificate | Certificate lifecycle and trust configuration matter |
| Kerberos / integrated authentication | Trusted identity infrastructure issues service tickets | Requires correct trust and time configuration |
| Token-based authentication | Valid short-lived token establishes identity where supported | Validate issuer, audience, expiration and privileges |
| MFA | Combines independent evidence factors | Protects against many credential theft scenarios; not every attack |
| Peer/OS authentication | Trusts a verified local operating-system identity | Depends on host and identity mapping security |

Transport encryption (TLS) protects credentials and traffic from interception and tampering in transit when certificate validation is correctly configured. TLS server authentication verifies the server; mutual TLS also authenticates the client. Encrypting a connection without verifying the server identity does not adequately protect against impersonation.

### 5.2.3 Application identities vs database identities
A web application may authenticate thousands of end users while connecting to the database through a small connection pool and one or several service accounts. The DBMS sees the service identity unless the application deliberately propagates a verified user context or uses per-user database credentials. Thus application-level authorization remains necessary. Never assume a successful application login automatically grants arbitrary database operations.

Store credentials in a secret manager or another protected configuration mechanism, not source code or public repositories. Use separate production and development identities; revoke or rotate compromised credentials. Avoid shared administrator accounts because they weaken accountability.

---
## 5.3 Authorization and Access Control
Authorization evaluates whether an authenticated subject is permitted to perform an action on an object. A subject may be a user, process or role; an object may be a database, schema, table, view, row, column or routine. An access control policy defines permitted operations such as SELECT, INSERT, UPDATE, DELETE, EXECUTE or DDL administration.

### 5.3.1 Access control matrix
The access matrix expresses rights of subjects over objects. Rows represent subjects, columns represent objects and cells list permitted operations. An access control list (ACL) stores the object-oriented view: which subjects may perform which operations on an object. A capability list stores a subject-oriented view: which objects and operations a subject can access. A capability in a capability-based security model is typically an unforgeable reference or token granting specific authority, not simply a list printed on screen.

| Subject | Student | Marks | Payroll |
|---|---|---|---|
| Registrar | SELECT, INSERT, UPDATE | SELECT | — |
| Faculty | SELECT | SELECT, UPDATE | — |
| Accounts | SELECT | — | SELECT, UPDATE |

> [!example]- Identify permitted actions from the access matrix.
> Faculty may read Student and read/update Marks but has no Payroll privilege. Registrar may insert Student records but cannot update Marks under the displayed policy. Accounts can update Payroll but cannot delete Payroll rows because DELETE is not listed. Under default deny, absence of a permission means denial.

### 5.3.2 SQL privileges and delegation
SQL privileges can be granted to users or roles. The following is illustrative standard-like SQL; account creation, role membership and privilege revocation syntax varies across DBMSs.

```sql
CREATE ROLE marks_reader;
GRANT SELECT ON Marks TO marks_reader;
GRANT marks_reader TO faculty_user;
REVOKE marks_reader FROM faculty_user;
```

`WITH GRANT OPTION` permits a recipient to delegate an object privilege to others; role membership delegation may use an administration option. Grant only when delegation is needed. Revocation may cascade to grants that depended solely on the revoked grant, subject to product rules and alternative grant paths. `RESTRICT` can reject a revocation that would require dependent revocations; `CASCADE` can revoke dependent grants where supported. Revoking one grant does not necessarily remove effective access if the user obtains the privilege through another role or grant.

Privileges differ in scope: object-level privileges permit actions on a table or view, while system/administrative privileges allow broader operations such as creating objects or managing accounts. Ownership may grant implicit administrative rights; avoid making application accounts object owners unless necessary.

### 5.3.3 Views, column privileges and row-level security
A view can expose only selected columns or filtered rows. For example:

```sql
CREATE VIEW PublicStudent AS
SELECT StudentID, Name, DeptID FROM Student;
GRANT SELECT ON PublicStudent TO marks_reader;
```

A view does not provide meaningful restriction if the same user can directly read the base table. View security depends on privilege evaluation, ownership, routine execution context and engine-specific behavior. Column-level grants can restrict which attributes are accessed. Row-level security (RLS) enforces predicates limiting rows according to a user's or tenant's authorized context. A multi-tenant database must bind the tenant context to an authenticated identity, not accept arbitrary tenant identifiers as proof of access.

Stored routines can expose tightly scoped operations instead of granting direct table writes. Definer-rights routines run with a privileged owner's authority in supported systems; invoker-rights routines run with caller privileges. Privileged routines require careful validation, safe name resolution and minimal permissions. Check whether administrators, owners or special roles bypass RLS in the target DBMS.

---
## 5.4 Discretionary, Mandatory and Role-Based Access Control
### 5.4.1 Discretionary access control (DAC)
DAC permits resource owners or authorized principals to decide who receives access, according to the system's delegation rules. SQL `GRANT` and `REVOKE` are typical mechanisms. It offers flexible collaboration but can create complex privilege chains, inconsistent policy and unauthorized redistribution by users who can legitimately read the data.

> [!example]- Explain a DAC grant chain.
> Owner A grants SELECT on Results to B with grant option. B grants SELECT to C. If A revokes B's grant with cascading semantics, C may lose the dependent grant as well. If C also received an independent grant from A or another valid path, C may retain effective access. A grant with grant option is broader than ordinary SELECT because it includes delegation authority.

### 5.4.2 Mandatory access control (MAC)
MAC enforces centrally administered rules that subjects and ordinary object owners cannot arbitrarily override. Classical multilevel security assigns labels to subjects (clearances) and objects (classifications), such as Unclassified < Confidential < Secret < Top Secret. Labels may also include compartments; dominance requires an appropriate classification and all required compartments.

The Bell–LaPadula model focuses on confidentiality: the simple security property prohibits read-up (a subject cannot read a higher classification); the star property prohibits write-down (a subject cannot write to a lower classification), assuming the basic model and no trusted declassification exception. This prevents information flowing from higher classifications to lower ones through ordinary writes. It does not by itself enforce integrity or availability.

The strict Biba integrity model reverses the direction to protect high-integrity data: no read-down (avoid consuming lower-integrity information) and no write-up (avoid modifying higher-integrity objects). These are abstract information-flow models, not universal descriptions of every MAC system.

> [!example]- A subject has Secret clearance. Under basic Bell–LaPadula, what may they read and write?
> Assuming classification order alone and no compartments or additional DAC constraints, the subject may read Secret and lower-classified objects but may not read Top Secret. They may write at Secret or higher classification under the star property but may not write below Secret. Actual writing also requires ordinary operation permissions and policy authorization. Under strict Biba with analogous integrity levels, the allowed directions are reversed.

### 5.4.3 Role-based access control (RBAC)
RBAC assigns permissions to roles representing organizational responsibilities, and assigns users to roles. A session may activate an allowed subset of roles. This simplifies administration because access changes with job responsibility rather than requiring per-user grants on every object.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart LR
    U1["Faculty member"] --> R1["Faculty role"]
    U2["Faculty member"] --> R1
    U3["Registrar"] --> R2["Registrar role"]
    R1 --> P1["Read students"]
    R1 --> P2["Update marks"]
    R2 --> P1
    R2 --> P3["Manage enrollments"]
```

Core RBAC defines user-role and permission-role assignments. Hierarchical RBAC permits role inheritance, such as a senior role inheriting selected junior role permissions. Constrained RBAC adds rules like separation of duties: static separation prevents a user from holding conflicting roles; dynamic separation restricts simultaneous activation. For example, a purchase requester should not approve the same purchase. RBAC can become cumbersome if thousands of narrowly scoped roles are created for every tenant or exception (role explosion).

### 5.4.4 Comparison of access control models
| Feature | DAC | MAC | RBAC |
|---|---|---|---|
| Authority | Owner / authorized grantor | Central policy | Role administration |
| Basis | Identity and explicit grants | Security labels and policy | Job roles and permissions |
| Delegation | Often supported | Restricted by mandatory policy | Governed by role policy |
| Flexibility | High | Lower for ordinary users | High for organizational roles |
| Typical use | SQL object sharing | Classified or tightly controlled environments | Enterprise applications and administration |

Attribute-based access control (ABAC) is an additional interview-relevant model that uses attributes of subjects, resources, actions and environment. Example: a physician may access a patient record only if assigned to the patient and acting within an authorized context. RBAC and ABAC can coexist; MAC and DAC rules may also be layered. The categories describe policy approaches, not mutually exclusive systems.

---
## 5.5 Intrusion Detection and Auditing
An intrusion detection system (IDS) monitors activities to identify suspected attacks or policy violations. Database activity monitoring focuses on database logins, statements, changes, privilege modifications and suspicious access patterns. An IDS typically alerts; an intrusion prevention system (IPS) can block or interrupt selected traffic or activity. Prevention must be tuned carefully to avoid interrupting legitimate services.

### 5.5.1 Detection approaches
Signature-based detection matches known malicious patterns or indicators. It can identify familiar attacks accurately but may miss novel attacks or changed patterns. Anomaly-based detection builds a baseline of normal behavior and flags deviations, such as a service account suddenly reading millions of records. It can identify unknown behavior but may produce false positives when legitimate workloads change. Rule/policy-based detection flags defined violations, such as a read-only role issuing DDL. Hybrid systems combine these techniques.

Host-based IDS monitors activity on hosts (processes, files, system and application logs). Network-based IDS monitors network traffic; encrypted sessions limit payload visibility unless monitored at an authorized endpoint. Database-native auditing can see logical statements and object access even when network traffic is encrypted, depending on configuration.

### 5.5.2 Audit trail and monitoring pipeline
```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    A["Login and SQL activity"] --> B["Database audit events"]
    B --> C["Protected log collection"]
    C --> D["Rules and anomaly detection"]
    D --> E{Suspicious activity?}
    E -->|No| F["Retain according to policy"]
    E -->|Yes| G["Alert and investigate"]
    G --> H["Contain and remediate"]
```

Useful events include failed and successful administrative logins, privilege grants, schema changes, sensitive table access, unusually large exports, backup access and configuration changes. Logs should include timestamps, authenticated identity, operation and outcome where appropriate. Protect log confidentiality and integrity, restrict deletion privileges and retain records according to applicable policy. Avoid recording passwords, bearer tokens or unnecessary sensitive query parameters in audit logs. Centralized monitoring and time synchronization help correlate events across services.

An audit log is not itself intrusion detection: the log records activity; detection analyzes it. A transaction recovery log is primarily intended for recovery and replication, not necessarily a complete user-level security audit trail.

### 5.5.3 IDS evaluation metrics
True positive (TP): real intrusion detected. False positive (FP): legitimate activity flagged. True negative (TN): legitimate activity correctly not flagged. False negative (FN): intrusion missed.

$$\text{Precision}=\frac{TP}{TP+FP},\qquad\text{Recall}=\frac{TP}{TP+FN}$$
$$\text{False positive rate}=\frac{FP}{FP+TN},\qquad F_1=\frac{2PR}{P+R}$$

> [!example]- Calculate IDS metrics for TP=90, FN=10, FP=45, TN=855.
> Precision=90/135=66.67%. Recall=90/100=90%. False positive rate=45/900=5%. Accuracy=(90+855)/1000=94.5%. F1=180/(180+45+10)=76.60%. Despite high accuracy, one-third of alerts are false positives. This matters because excessive alerts can overwhelm analysts.

---
## 5.6 SQL Injection
SQL injection occurs when untrusted input is incorporated into SQL syntax rather than treated as data. An attacker may alter a query's intended meaning, bypass checks or access/modify data within the application's effective database privileges. The root cause is failure to preserve the boundary between code and data; it is not a flaw in SQL itself.

### 5.6.1 Unsafe query construction and prevention
The following example illustrates a coding mistake and its correction without executing an attack. Concatenating a search value into a query makes the value part of SQL text.

```python
# Unsafe: user-supplied value is inserted into SQL syntax.
query = "SELECT StudentID FROM Student WHERE Name = '" + name + "'"
```

Use a prepared/parameterized statement so SQL structure and bound values remain separate. For Python's sqlite3 API, placeholders use `?`; other drivers may use `%s`, `$1`, named parameters or other conventions.

```python
# Safe parameter binding with sqlite3.
cursor.execute(
    "SELECT StudentID FROM Student WHERE Name = ?",
    (name,)
)
rows = cursor.fetchall()
```

The driver passes the value as data. A name containing quotation marks, such as `O'Connor`, is handled without treating the quotation mark as the end of the SQL literal. Do not manually interpolate user values into placeholders or quote the placeholder itself. Parameterization applies to queries and DML, including statements issued inside stored routines when they use dynamic SQL.

### 5.6.2 Common SQL injection categories
In-band injection retrieves information through the same application channel, including error-based behavior or altered query result sets. Inferential/blind injection attempts to infer information from changes in responses or timing even when query results are not directly displayed. Out-of-band injection attempts to use a separate communication channel where database capabilities permit it. Second-order injection occurs when input is stored safely initially but is later concatenated into another dynamic query. These classifications describe how a vulnerability may manifest; the primary defensive principle is the same: parameterize values and constrain query structure.

### 5.6.3 Defense-in-depth controls
Parameter binding is the primary defense for values. Table names, column names and sort directions usually cannot be bound as normal scalar parameters; map user options through a fixed allowlist of permitted SQL fragments. For example:

```python
sort_columns = {"name": "Name", "id": "StudentID"}
column = sort_columns.get(requested_sort, "StudentID")
cursor.execute(f"SELECT StudentID, Name FROM Student ORDER BY {column}")
```

Only developer-defined identifiers enter the SQL text. Validate input types, ranges and length to enforce business rules, but do not substitute validation or manual escaping for parameterization. Use least-privileged service accounts so a compromised read-only function cannot perform administrative operations. Avoid exposing internal SQL errors to users; return controlled messages and log relevant diagnostics securely. Security testing, code review, dependency maintenance and monitoring help find remaining flaws. A web application firewall can reduce some malicious requests but does not repair unsafe query construction. An ORM can help bind values but raw SQL, dynamic identifiers and unsafe string interpolation remain risky.

> [!example]- Is input validation alone enough to prevent SQL injection?
> No. A valid name may contain apostrophes, and a validation rule may be incomplete or inconsistently applied. Parameterize the value, then validate its domain separately. Dynamic identifiers require an allowlist or safe engine-supported identifier handling because a normal bind parameter represents a value, not SQL syntax. The application should also run with only the privileges needed for its task.

---
## 5.7 Additional Security Concepts for Interviews
### 5.7.1 Encryption, hashing and masking
Encryption is reversible with an appropriate key and protects confidentiality. Hashing produces a digest and is not designed to be reversed; password hashing additionally uses a deliberately costly function and a salt. Data masking hides portions of a value from particular users or produces sanitized copies. Tokenization substitutes a surrogate token for a sensitive value and may use a protected mapping system. These controls solve different problems.

Encryption at rest protects stored files, disks or backups from certain unauthorized physical/storage access. It does not automatically prevent an authenticated DBMS user from querying decrypted data. Encryption in transit protects data crossing networks. Application-side encryption can reduce database exposure to plaintext, but complicates query operations and key management. Protect and rotate encryption keys independently of the data, control access to key services and maintain a tested recovery process for encrypted backups.

### 5.7.2 Multi-tenant security and authorization bugs
A multi-tenant database may use separate databases, separate schemas or shared tables with tenant identifiers. Shared-table design requires consistently enforced tenant isolation, including joins, writes, foreign keys and background jobs. Authentication only proves identity; it does not prove that a user is allowed to access every object whose ID they supply. Object-level authorization checks must scope access to the authenticated tenant/user. Row-level policies and tenant-aware keys can add database-side enforcement.

### 5.7.3 Hardening and incident response
Restrict database network access to approved application and administrative paths. Use individual administrative accounts, least-privilege roles, encrypted connections, secure secrets, patched software, protected backups and tested recovery procedures. Review effective privileges periodically and remove unused accounts. Separate development/test data from production and sanitize copies when possible.

When a suspected incident occurs, preserve evidence, assess affected identities and objects, contain unauthorized access, rotate or revoke compromised credentials, remediate the underlying flaw, restore affected data if needed, and verify that controls work. Avoid treating deletion of logs or a password reset as proof that an incident has been resolved. Availability controls such as resource quotas, query limits, connection management and failover complement access security.

---
## 5.8 Exam and Interview Revision
| Question | Answer cue |
|---|---|
| Authentication vs authorization? | Identity verification vs determining allowed actions |
| DAC vs MAC vs RBAC? | Owner grants vs centralized mandatory rules vs roles |
| What does WITH GRANT OPTION do? | Allows delegation of the specified privilege |
| Bell–LaPadula vs Biba? | Confidentiality (no read-up/write-down) vs integrity (no read-down/write-up) |
| IDS vs IPS? | Detect and alert vs detect and actively prevent |
| Signature vs anomaly detection? | Known patterns vs deviations from normal behavior |
| What causes SQL injection? | Untrusted values interpreted as SQL code |
| Primary SQL injection defense? | Parameter binding, plus allowlisting for dynamic identifiers |
| Is an ORM automatically safe? | No; unsafe raw queries and interpolation can reintroduce injection |
| Encryption vs hashing? | Reversible with key vs one-way digest; password hashing requires a dedicated KDF |
| Why isn't a view alone sufficient? | Base-table privileges and execution context can bypass intended restrictions |
| Why audit a database? | Accountability, detection and investigation; protect the logs |

For a long-answer security question, define the threat, explain the relevant policy or mechanism, draw the enforcement flow and discuss limitations. For interviews, emphasize least privilege, application/database authorization boundaries, parameterized SQL, safe handling of identifiers, RLS and practical limitations of encryption.

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
- [[04 - Transport Layer]]
- [[05 - Application Layer]]
- [[CN Syllabus]]
- [[01 - Database System Architecture]]
- [[02 - Relational Query Languages and Database Design]]
- [[03 - Storage Strategies]]
- [[04 - Transaction Processing]]
- [[06 - Advanced Topics]]
- [[DBMS Syllabus]]
- [[Semester 6]]
- [[RM Syllabus]]

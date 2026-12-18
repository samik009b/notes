---

subject: Computer Networks
Studied: false
revised: 0
Weightage:
Comments:
Links:
---

> Check [[#Related files]]

# Application Layer
## 5.1 Application Layer Fundamentals
The application layer defines the protocols through which distributed applications exchange meaningful information. While transport protocols move bytes or messages between processes, application protocols define message formats, request/response semantics, naming, authentication and other rules required for a particular service. Application protocols may use TCP, UDP, QUIC or other transports depending on their requirements.

In the client-server model, a server offers a service and clients initiate requests. A server can also act as a client of another service, as in a web application requesting a database or a DNS resolver querying an authoritative server. In peer-to-peer systems, peers can both request and provide resources. Many real systems combine both architectures. Protocol state may be maintained at an application server, an intermediary, a client or a transport endpoint; a stateless request protocol does not imply that the entire application has no state.

| Protocol | Common default port / transport | Main purpose |
|---|---|---|
| DNS | 53 UDP/TCP | Name resolution |
| DHCPv4 | 67/68 UDP | Host configuration |
| Telnet | 23 TCP | Legacy remote terminal |
| SSH | 22 TCP | Secure remote login |
| SMTP | 25 TCP (relay), 587 TCP (submission), 465 TCP (implicit TLS submission) | Mail transfer/submission |
| POP3 | 110 TCP, 995 TCP with implicit TLS | Mail retrieval |
| IMAP | 143 TCP, 993 TCP with implicit TLS | Mailbox access and synchronization |
| FTP | 21 TCP control, 20 TCP commonly for active-mode data | File transfer |
| HTTP | 80 TCP | Web communication |
| HTTPS | 443 TCP or UDP for HTTP/3 | Secure Web communication |
| SNMP | 161 UDP; notifications commonly 162 UDP | Network management |

Ports are defaults, not mandatory identifiers or proof that a particular protocol is running. A service may be configured on another port.

---
## 5.2 Domain Name System (DNS)
DNS is a distributed hierarchical naming system that stores resource records associated with domain names. It allows applications to use names rather than hard-coded IP addresses and supports other information such as mail routing and delegated authority. DNS is not a single central server, and a domain does not necessarily correspond to exactly one IP address.

### 5.2.1 Domain namespace and hierarchy
The DNS namespace is an inverted tree rooted at `.`. Labels are separated by dots. Top-level domains (TLDs) include generic TLDs such as `.com` and country-code TLDs such as `.in`. A domain such as `example.com` is below `com`; `www.example.com` is a subdomain/name within that domain. A fully qualified domain name (FQDN) includes the complete path to the root, which can be represented explicitly by a trailing dot, e.g. `www.example.com.`.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    R[Root .] --> COM[com]
    R --> ORG[org]
    R --> IN[in]
    COM --> EX[example.com]
    EX --> WWW[www.example.com]
    EX --> MAIL[mail.example.com]
    ORG --> O[example.org]
```

A domain is a subtree of the namespace, whereas a zone is the portion administered and served by a particular authoritative DNS configuration, excluding delegated child zones. Delegation uses NS records to point resolvers toward authoritative servers for a child. Glue address records can be supplied where necessary to avoid circular dependencies when finding those servers. Primary and secondary authoritative servers can distribute the same zone data; secondaries may obtain data via full or incremental zone transfer (AXFR/IXFR). Zone redundancy improves availability.

### 5.2.2 DNS components and name resolution
A stub resolver is usually the operating-system or application component making a DNS request. A recursive resolver obtains an answer on behalf of the requester, using its cache and queries to other servers as necessary. Root servers direct it toward the appropriate TLD servers, TLD servers toward authoritative servers, and authoritative servers supply authoritative data or further delegation. Each layer can be cached, so a typical lookup does not always contact the root.

Recursive resolution asks a server to return a final answer or error on the client's behalf. Iterative resolution allows the server to return its best available answer or a referral, and the requesting resolver follows referrals. These are query behaviors, not two entirely separate DNS infrastructures. A client often makes a recursive request to a resolver, which performs iterative queries to authoritative servers.

```mermaid
sequenceDiagram
    participant C as Client / stub resolver
    participant R as Recursive resolver
    participant Root as Root server
    participant T as com TLD server
    participant A as example.com authoritative server
    C->>R: Resolve www.example.com A
    Note over R: Cache miss
    R->>Root: Query
    Root-->>R: Referral to com
    R->>T: Query
    T-->>R: Referral to example.com authority
    R->>A: Query A record
    A-->>R: Address and TTL
    R-->>C: Answer; cache according to TTL
```

### 5.2.3 Resource records and message format
DNS resource records contain an owner name, type, class (usually IN), TTL and type-specific data. TTL specifies how long a cached record may ordinarily be reused. A resolver may also cache negative results according to negative caching rules. NXDOMAIN means a queried name does not exist, whereas NOERROR with no relevant answer can mean the name exists but the requested record type does not. DNS changes are therefore not necessarily visible to every resolver immediately.

| Record | Purpose | Example data |
|---|---|---|
| A | IPv4 address | `192.0.2.10` |
| AAAA | IPv6 address | `2001:db8::10` |
| CNAME | Alias to canonical DNS name | `origin.example.net.` |
| MX | Mail exchanger and preference | `10 mail.example.com.` |
| NS | Authoritative name server | `ns1.example.com.` |
| SOA | Zone administration and timing | Serial, refresh, retry, expire |
| PTR | Reverse DNS mapping | `host.example.com.` |
| TXT | Text-based data used by various applications | SPF or verification text |
| SRV | Service location with priority, weight and port | `_service._tcp` record |
| CAA | Certificate issuance policy | Permitted certificate authority |

An MX record points to a mail server name, not directly to an IP address. Lower MX preference numbers indicate preferred destinations. A CNAME owner generally cannot have other ordinary record data at the same name; therefore a standard CNAME at a zone apex conflicts with necessary SOA and NS records. Multiple address records can enable basic distribution, but DNS caching and client behavior affect the actual balance.

A DNS message has a 12-byte header containing transaction ID, flags and counts for the question, answer, authority and additional sections. Flags include QR (query/response), RD (recursion desired), RA (recursion available), AA (authoritative answer) and TC (truncation). RCODE expresses a response status. DNS names can use compression in wire messages. Classic DNS uses UDP for many small queries and TCP when required; TCP also supports normal queries and zone transfer. EDNS permits larger UDP payloads and extensions, but oversized datagrams can face fragmentation or filtering. A truncated UDP answer may lead a resolver to retry with TCP.

Reverse IPv4 resolution uses reversed octets under `in-addr.arpa`; IPv6 uses reversed hexadecimal nibbles under `ip6.arpa`.

> [!example]- Construct the reverse DNS name for `192.0.2.45`.
> Reverse the octets and append the IPv4 reverse namespace: `45.2.0.192.in-addr.arpa.`. Query its PTR record. A PTR record may be absent or may not match the forward name; reverse DNS is separately administered.

> [!example]- A resolver caches an A record with TTL 3600 seconds at 10:00. The authoritative address changes at 10:15. When can the resolver ordinarily stop using the old cached answer?
> The cached TTL expires at 11:00, assuming no early refresh, eviction, special stale-answer behavior or other policy. Updating authoritative DNS does not push a new record immediately into every recursive cache.

### 5.2.4 DNS security and troubleshooting
DNS spoofing/cache poisoning attempts to introduce false records. Transaction matching, source-port randomization and other validation measures reduce certain risks. DNSSEC authenticates signed DNS data through a chain of trust using signatures and DS/DNSKEY records; it provides origin authentication and integrity for validated data, not query confidentiality. DNS over TLS (DoT) and DNS over HTTPS (DoH) encrypt traffic between a client and the chosen resolver; DNS over QUIC is another encrypted transport. Encrypted DNS does not necessarily provide DNSSEC validation or hide all destination metadata from all parties.

Useful commands on Linux include:

```bash
dig example.com A
dig example.com AAAA
dig example.com MX
dig -x 192.0.2.45
dig +trace example.com
getent hosts example.com
```

`dig` queries DNS; `getent hosts` follows the system's name service configuration, potentially including `/etc/hosts` or other mechanisms. `dig +trace` attempts iterative resolution from the root, so its result may differ from an ordinary query to the configured recursive resolver.

### 5.2.5 Dynamic DNS (DDNS)
DDNS updates DNS records when underlying configuration changes, such as a home connection receiving a new public address or a managed DHCP client acquiring a lease. Standardized DNS Dynamic Update allows authorized clients or servers to modify zone records. TSIG uses a shared-secret message authentication mechanism to authenticate certain DNS transactions; managed DDNS providers may instead expose authenticated APIs. DHCP integration can update forward A/AAAA records and reverse PTR records when permitted by policy.

DDNS does not bypass NAT or firewalls. If a host is behind carrier-grade NAT without an inbound mapping, updating a name to the external address does not automatically make the host reachable. TTL and caching still influence how quickly clients see the change.

---
## 5.3 TELNET and Secure Remote Access
TELNET provides interactive remote terminal access over TCP, traditionally port 23. It defines a Network Virtual Terminal (NVT), an abstract terminal representation allowing different systems to exchange characters and control information. TELNET uses in-band commands introduced by IAC (Interpret As Command), including option negotiation such as WILL, WONT, DO and DONT. Client and server negotiate options such as echo and terminal behavior.

Ordinary Telnet transmits credentials and session content without encryption. An observer able to capture traffic can potentially read them. It also lacks modern secure server authentication. SSH (Secure Shell), commonly TCP port 22, provides encrypted transport, integrity protection, server host-key authentication and user authentication. SSH also supports secure tunneling and SFTP. Host-key verification is important: encryption without verifying the intended peer does not prevent a man-in-the-middle endpoint from impersonating the server.

| TELNET | SSH |
|---|---|
| Legacy remote terminal protocol | Secure remote access protocol |
| Typically TCP 23 | Typically TCP 22 |
| Ordinary session is plaintext | Encrypted and integrity-protected session |
| No modern default host authentication | Server host-key verification |
| Mainly historical or isolated lab use | Normal administrative remote access |

A terminal emulator is a local user interface; a remote access protocol transports interactions to another system. SSH is not the same as HTTPS despite both offering encrypted communication; their protocol purposes and trust mechanisms differ.

---
## 5.4 Electronic Mail (EMAIL)
Email is an asynchronous store-and-forward messaging system. A Mail User Agent (MUA) composes and reads messages. A Mail Submission Agent (MSA) accepts outgoing messages from authenticated users. Mail Transfer Agents (MTAs) exchange messages between servers, and a Mail Delivery Agent (MDA) delivers messages into recipient mailboxes. Mail access protocols allow a client to retrieve or synchronize stored mail.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    A[Sender MUA] -->|SMTP submission| B[Sender mail server]
    B -->|DNS MX lookup| D[DNS]
    B -->|SMTP relay| C[Recipient mail server]
    C --> M[Mailbox storage]
    M -->|IMAP / POP3 / webmail| E[Recipient MUA]
```

### 5.4.1 SMTP (Simple Mail Transfer Protocol)
SMTP is a push protocol for submitting and relaying email. Server-to-server relay commonly uses TCP 25, whereas authenticated client submission commonly uses 587 with STARTTLS or 465 with implicit TLS. An illustrative SMTP dialogue (simplified, omitting authentication and TLS) uses `EHLO`, `MAIL FROM`, one or more `RCPT TO`, `DATA` and `QUIT`. The server responds with numeric status codes; 2xx indicates success, 4xx temporary failure and 5xx permanent failure. A sending MTA may queue and retry messages after temporary failure.

```text
C: EHLO client.example.com
S: 250 ...
C: MAIL FROM:<sender@example.com>
S: 250 OK
C: RCPT TO:<recipient@example.net>
S: 250 OK
C: DATA
S: 354 End data with <CRLF>.<CRLF>
C: From: sender@example.com
C: To: recipient@example.net
C: Subject: Test
C:
C: Hello.
C: .
S: 250 Message accepted
C: QUIT
S: 221 Bye
```

The SMTP envelope (`MAIL FROM`, `RCPT TO`) controls transport and is distinct from visible message headers such as From, To and Subject. A Bcc recipient can be in the envelope without appearing in the delivered visible headers. Acceptance by an intermediate SMTP server does not guarantee that the final recipient has read the message or even that final mailbox delivery will succeed.

### 5.4.2 MIME, POP3 and IMAP
MIME (Multipurpose Internet Mail Extensions) extends message representation to support different content types, non-ASCII text and attachments. Headers such as `Content-Type`, `Content-Transfer-Encoding` and multipart boundaries describe the structure. Base64 represents arbitrary binary bytes using a restricted text alphabet; it is an encoding, not encryption. A Base64 body of $n$ raw bytes needs $4\lceil n/3\rceil$ characters before line wrapping and headers.

> [!example]- A 3 MB attachment is Base64 encoded. What is the approximate encoded size?
> Assuming 3,000,000 bytes, output length = $4\lceil3000000/3\rceil=4,000,000$ characters, approximately 4 MB before MIME headers and line-break overhead. This is roughly 33% expansion.

POP3 is a mailbox retrieval protocol typically using TCP 110 or implicit TLS 995. Its traditional model downloads messages to a client, with optional deletion from the server. IMAP typically uses TCP 143 or implicit TLS 993 and maintains server-side mailbox folders, flags and synchronization; multiple clients can access a common mailbox. Webmail normally uses HTTP(S) between browser and provider, while provider backends handle mail storage and transfer.

| SMTP | POP3 | IMAP |
|---|---|---|
| Sends/submits/relays mail | Retrieves mail | Accesses and synchronizes mailboxes |
| Push-oriented | Download-oriented | Server-side mailbox state |
| Does not replace mailbox access | Limited mailbox management | Rich folder and flag management |

### 5.4.3 Email security
TLS protects an individual mail transport connection when negotiated and properly authenticated; it does not necessarily encrypt the message end-to-end through every server. SPF publishes which servers are authorized to send for an envelope-sender domain. DKIM uses a domain's signature to authenticate selected message headers and body content. DMARC evaluates alignment between the visible From domain and authenticated SPF and/or DKIM identifiers and publishes handling/reporting policy. These mechanisms reduce some forms of domain spoofing but do not guarantee that a message is trustworthy or prevent all lookalike-domain attacks. End-to-end mail encryption/signing systems include OpenPGP and S/MIME.

---
## 5.5 File Transfer Protocol (FTP)
FTP provides file and directory operations using separate TCP connections for control and data. The control connection typically stays open on server port 21 for commands and replies. A data connection is created for directory listings or file transfers. Commands include USER, PASS, LIST, RETR, STOR, TYPE and QUIT. FTP supports text and binary transfer modes; binary mode avoids text-oriented conversions that could corrupt arbitrary files.

### 5.5.1 Active and passive FTP
In active mode, the client tells the server which client address/port to use, traditionally with PORT. The server initiates the data connection from its data port (commonly TCP 20) toward the client. In passive mode, the client requests a listening data endpoint using PASV (or EPSV), and initiates the data connection to the server's selected port. Passive mode is generally easier for clients behind NAT and stateful firewalls, although the server must make appropriate passive ports reachable.

```mermaid
sequenceDiagram
    participant C as FTP client
    participant S as FTP server
    C->>S: TCP control connection to port 21
    alt Active mode
        C->>S: PORT: client data endpoint
        S->>C: Server initiates data connection (traditionally from 20)
    else Passive mode
        C->>S: PASV / EPSV
        S-->>C: Server data port
        C->>S: Client initiates data connection to that port
    end
    Note over C,S: Control and data channels are separate
```

Ordinary FTP sends credentials and data in plaintext. FTPS adds TLS to FTP; explicit FTPS usually negotiates TLS using AUTH TLS on port 21, while implicit FTPS conventionally uses port 990 for control. SFTP is the SSH File Transfer Protocol and is a different protocol, commonly carried over SSH on port 22. SCP is another SSH-associated file transfer mechanism. SFTP is not FTP over TLS, and FTPS is not SSH-based.

---
## 5.6 World Wide Web (WWW) and HTTP
The Web is a distributed system of linked resources accessed using identifiers (URLs) and application protocols such as HTTP. The Internet is the underlying interconnected network infrastructure; the Web is one service using it. A browser retrieves resources, parses HTML, applies CSS, executes JavaScript and may initiate additional network requests. HTTP can also support APIs and non-browser clients.

### 5.6.1 URL, origin and Web architecture
Consider `https://example.com:443/docs/page?q=network#intro`. The scheme is `https`, host is `example.com`, explicit port is 443, path is `/docs/page`, query is `q=network`, and fragment is `intro`. The fragment is generally interpreted by the client and not sent in an ordinary HTTP request. A Web origin is the tuple scheme, host and port (with default port normalization). Different origins can be on the same physical server.

A web server handles requests; a reverse proxy receives client requests on behalf of backends; a forward proxy acts on behalf of clients. A load balancer distributes traffic among endpoints. A content delivery network (CDN) serves or proxies content near users and may cache responses, terminate TLS or apply security rules. An origin server provides the authoritative application response when the cache cannot serve it. Layer 4 balancing uses transport-level information; Layer 7 balancing can inspect application protocol details such as HTTP host or path where accessible.

### 5.6.2 HTTP request and response
HTTP defines request/response semantics. In HTTP/1.1, messages can be illustrated using textual start lines and headers followed by an empty line and optional body. HTTP/2 and HTTP/3 encode equivalent semantics using binary framing rather than this literal text format.

```http
GET /api/items?limit=10 HTTP/1.1
Host: example.com
Accept: application/json

```

```http
HTTP/1.1 200 OK
Content-Type: application/json
Content-Length: 12

{"items":[]}
```

The Host field permits name-based virtual hosting. Content-Type describes the representation; Content-Length describes message content length when applicable. Authorization can carry credentials or tokens; Accept expresses preferred response media types. Headers and bodies must be interpreted according to the protocol's framing rules, not simply arbitrary string splitting.

| Method | Typical semantic purpose | Safe? | Idempotent by HTTP semantics? |
|---|---|---|---|
| GET | Retrieve a representation | Yes | Yes |
| HEAD | Like GET without response content | Yes | Yes |
| POST | Perform resource-specific processing, often creation | No | Not generally |
| PUT | Create or replace state at a target URI | No | Yes |
| PATCH | Apply partial modification | No | Not generally |
| DELETE | Remove target resource association | No | Yes |
| OPTIONS | Discover communication options | Yes | Yes |

Safe means the client does not request a state change as the method's intended semantics, not that logging or other incidental effects are impossible. Idempotent means repeating the same intended operation has the same intended effect as executing it once; response status can differ (e.g. repeated DELETE). An application can make a POST operation effectively idempotent using an idempotency key and server-side deduplication. A lost response does not prove that the server failed to process a request.

### 5.6.3 Status codes and state
| Class | Meaning | Common examples |
|---|---|---|
| 1xx | Informational | 100 Continue, 101 Switching Protocols |
| 2xx | Success | 200 OK, 201 Created, 204 No Content |
| 3xx | Redirection and conditional reuse | 301, 302, 304 Not Modified, 307, 308 |
| 4xx | Client-side request problem | 400, 401, 403, 404, 409, 429 |
| 5xx | Server-side failure | 500, 502, 503, 504 |

401 indicates missing or invalid authentication credentials in common usage; 403 means the server refuses the request, often due to insufficient authorization. 502 is a bad gateway response from an upstream interaction; 504 is a gateway timeout. 429 commonly indicates too many requests; Retry-After can communicate when to retry. 307 and 308 preserve the method in redirects, unlike some historical handling of 301/302.

HTTP is stateless at the protocol semantic level: each request has independently interpretable semantics. Applications can maintain sessions through cookies, server-side session IDs, tokens or other state. A server can set a cookie using `Set-Cookie`; the browser includes eligible cookies in subsequent requests. Secure restricts cookie transmission to secure contexts as specified, HttpOnly prevents access through ordinary script cookie APIs, and SameSite helps control cross-site sending. These attributes address different risks and do not replace proper authorization. CORS controls browser cross-origin access to responses; it is not server authentication or a general firewall.

### 5.6.4 Persistent connections, versions and caching
HTTP/1.0 traditionally used nonpersistent connections unless extensions negotiated reuse. HTTP/1.1 normally allows persistent connections and reuses TCP for multiple requests. HTTP/1.1 pipelining is not equivalent to multiplexing independent responses; ordered responses can cause application-level blocking. HTTP/2 multiplexes binary streams over one TCP connection and compresses headers with HPACK. A lost TCP byte can still delay all streams sharing that connection. HTTP/3 runs HTTP semantics over QUIC (UDP-based, encrypted using TLS 1.3 mechanisms); QUIC offers independent streams and reduces cross-stream transport head-of-line blocking. It does not remove congestion or all forms of dependency.

> [!example]- A page consists of one HTML file and five small objects, fetched sequentially over HTTP/1.0 nonpersistent TCP without TLS. Ignore transmission and processing time; each connection needs one RTT for handshake and one RTT for request/response. Estimate latency.
> Each of six objects takes approximately 2 RTTs, so total = 12 RTTs. At RTT 40 ms, this is 480 ms. With one persistent connection and strictly sequential requests, approximate cost is 1 RTT for handshake plus 6 RTTs for responses = 7 RTTs (280 ms). Parallel fetching, DNS, TLS, resource discovery and real payload transfer change actual latency.

HTTP caching reduces latency and origin load. `Cache-Control: max-age` declares freshness lifetime; `no-cache` requires validation before reuse, while `no-store` directs caches not to store the response. `ETag` and `Last-Modified` enable conditional requests using `If-None-Match` and `If-Modified-Since`. A 304 response indicates the stored representation can be reused under applicable rules. `Vary` affects cache keys according to request headers, e.g. `Accept-Encoding`. Shared caches must avoid incorrectly reusing private or user-specific responses. Cache invalidation and consistency are application concerns, not solved simply by adding a CDN.

### 5.6.5 HTTPS, TLS and the full request path
HTTPS is HTTP over a secure transport using TLS, with confidentiality, integrity and authenticated server identity under normal certificate verification. A typical TLS 1.3 handshake exchanges supported parameters and ephemeral key shares, authenticates the server with a certificate and proof of private-key possession, verifies handshake integrity and derives symmetric traffic keys. Certificates bind public keys to identities; a client checks the trusted chain, hostname and validity conditions. Encryption alone is insufficient if certificate validation is bypassed. TLS can also authenticate clients through client certificates (mTLS). Resumption can reduce setup cost; early data (0-RTT) can be replayable and should be handled with appropriate application safeguards.

```mermaid
sequenceDiagram
    participant B as Browser
    participant D as DNS resolver
    participant S as HTTPS server / proxy
    B->>D: Resolve domain (if not cached)
    D-->>B: IP address information
    B->>S: TCP SYN
    S-->>B: SYN+ACK
    B->>S: ACK
    B->>S: TLS ClientHello and key share
    S-->>B: ServerHello, encrypted handshake and certificate proof
    B->>S: Verify server; Finished
    B->>S: Encrypted HTTP request
    S-->>B: Encrypted HTTP response
```

This is a simplified fresh HTTPS-over-TCP path; HTTP/3 integrates transport and TLS setup in QUIC rather than using a TCP handshake. A browser may reuse DNS entries, connections and cached resources. Before the first IP packet is sent, route lookup and ARP/Neighbor Discovery may be necessary. Routers forward the packet across networks, and a server or reverse proxy processes the request before returning a response. The browser then parses and renders content and fetches additional resources.

Useful diagnostics: `curl -I https://example.com`, `curl -v https://example.com`, and browser developer tools' Network panel. DNS, connectivity, certificate validity, HTTP status and application errors are separate failure categories. Avoid ignoring certificate errors as a normal troubleshooting fix.

---
## 5.7 Simple Network Management Protocol (SNMP)
SNMP enables monitoring and management of network devices such as routers, switches and servers. A manager (network management station) queries agents running on managed devices. Agents expose managed objects through a Management Information Base (MIB), which defines their structure and semantics. Each object has an Object Identifier (OID), a hierarchical numerical identifier. For example, standard MIB objects can represent interface counters or system uptime.

| Operation | Purpose |
|---|---|
| GET | Retrieve values of specified objects |
| GETNEXT | Retrieve the next object in OID order |
| GETBULK | Efficient retrieval of multiple values (v2c/v3) |
| SET | Modify a writable managed object if authorized |
| RESPONSE | Return results or error information |
| TRAP | Unsolicited notification, without protocol acknowledgment |
| INFORM | Notification requiring a response |

SNMP queries commonly use UDP 161 and notifications UDP 162. Polling obtains periodic snapshots; traps/informs communicate asynchronous events. Polling alone can miss short events, while notifications alone may be lost or fail to describe ongoing performance. Counters can wrap or reset; rates require differences over known sample intervals and handling of discontinuities.

> [!example]- An interface's outbound octet counter increases by 75,000,000 bytes in 60 seconds. Find average bit rate and utilization on a 100 Mbps link.
> Bit rate = $75,000,000\times8/60=10,000,000$ bps = 10 Mbps. Approximate utilization = 10%. The counter's definition determines which overhead bytes are included; counter reset/wrap is assumed absent.

SNMPv1 and v2c use community-based access with plaintext community strings in ordinary operation; v2c improves operations such as GETBULK. SNMPv3 supports user-based authentication, integrity and privacy (encryption), along with access control. Its security levels include noAuthNoPriv, authNoPriv and authPriv; SNMPv3 does not automatically encrypt unless appropriately configured. Restrict management reachability and privileges, and prefer authenticated encrypted management where feasible. Modern telemetry systems may stream structured metrics rather than relying entirely on SNMP polling.

---
## 5.8 Bluetooth
Bluetooth is a short-range wireless technology for personal area networking, primarily operating in the 2.4 GHz ISM band. It belongs to wireless networking rather than the application layer in a strict OSI classification; it is included here because the syllabus groups it with application topics. Bluetooth Classic (BR/EDR) and Bluetooth Low Energy (LE) are distinct radio/link modes in the Bluetooth family. Classic commonly supports sustained audio and device connections; LE emphasizes energy-efficient communication and also supports modern audio capabilities through LE Audio.

### 5.8.1 Piconets, scatternets and channels
In a classical Bluetooth piconet, a central device coordinates communication with peripheral devices; the older textbook terms are master and slave. A Classic piconet can have up to seven active peripherals under its classical addressing model. Multiple interconnected piconets form a scatternet conceptually, with devices participating in more than one piconet. This is not the same as Bluetooth Mesh, which uses a separate mesh networking architecture over Bluetooth LE.

Bluetooth Classic uses 79 nominal 1 MHz radio channels in the usual band plan and frequency hopping. Adaptive frequency hopping helps avoid occupied channels. Bluetooth LE uses 40 nominal 2 MHz channels, including three primary advertising channels and 37 general-purpose channels that can be used for data and other LE procedures. LE devices can advertise without an established connection; scanners discover advertisements, and a central can initiate a connection to a connectable peripheral.

### 5.8.2 Bluetooth stack and security
Classic and LE use different link-layer details but share the broader Bluetooth architecture. HCI (Host Controller Interface) provides a standardized interface between host software and controller. L2CAP provides logical channel multiplexing and adaptation. In LE, ATT defines attribute access, GATT organizes attributes into services and characteristics, GAP defines discovery/connection roles and procedures, and SMP manages security procedures. A peripheral such as a temperature sensor can expose a GATT characteristic for a central to read or subscribe to notifications. Bluetooth profiles define interoperable behavior for use cases; A2DP is associated with Classic audio, while HID supports input device use cases.

Pairing establishes shared security material; bonding stores keys for future connections. Encryption protects link traffic when enabled, but protection against impersonation depends on the pairing method and authentication. Just Works pairing generally lacks authenticated man-in-the-middle protection. Bluetooth range varies with radio configuration, transmit power, antennas, environment and protocol mode; there is no universal 10 m limit.

| Bluetooth | Wi-Fi |
|---|---|
| Primarily personal-area use | Primarily local network access |
| Designed for device connectivity and varied power profiles | Designed for general IP connectivity and higher throughput |
| Classic hopping and LE-specific channel procedures | 802.11 channel access and OFDM-based PHYs in common modes |
| Bluetooth profiles/services | IP applications over LAN connectivity |

---
## 5.9 Firewalls
A firewall enforces network communication policy by permitting, rejecting or dropping traffic according to rules and state. Host firewalls protect individual machines; network firewalls protect boundaries or segments. A default-deny policy allows explicitly permitted traffic and blocks the remainder, reducing accidental exposure. Firewalls do not automatically make a permitted service secure: application vulnerabilities and stolen credentials can still be exploited through allowed traffic.

### 5.9.1 Firewall types and network placement
A stateless packet filter examines fields such as source/destination IP, protocol, ports and interface without tracking connection history. A stateful firewall tracks flows and can permit legitimate return traffic according to state and policy. An application proxy terminates or intermediates application connections and can inspect application semantics where accessible. A next-generation firewall can combine stateful filtering with application identification, intrusion prevention and other features. A Web Application Firewall (WAF) specifically inspects HTTP application traffic to help mitigate classes of attacks; it does not replace network filtering or secure code.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart LR
    I[Internet] --> F[Edge firewall]
    F --> D[DMZ: public reverse proxy]
    D --> G[Internal firewall / policy boundary]
    G --> A[Application servers]
    A --> DB[Restricted database network]
```

A DMZ is a network segment for services exposed to less-trusted networks, with controlled access to internal systems. Segmentation limits lateral movement. An ACL is an ordered or otherwise evaluated set of permit/deny rules; exact rule order, direction and state semantics depend on the device. NAT translates addresses and is not inherently a security policy. A VPN creates a protected logical connection or network path, but authenticated VPN users still need appropriate access controls.

An IDS detects suspicious activity and alerts, while an IPS can actively block or modify traffic. Network IDS/IPS observes network traffic; host-based mechanisms observe endpoint activity. Encrypted traffic can limit content inspection unless authorized decryption occurs at an appropriate endpoint/intermediary. Log monitoring, patching, least privilege and application security complement firewalls.

> [!example]- A public web application should accept HTTPS from clients, but its database should not be directly reachable from the Internet. Propose a policy.
> Permit inbound TCP 443 to the authorized reverse proxy/application entry point (and UDP 443 if HTTP/3 is intentionally supported). Permit only necessary backend connections from authorized proxies to application servers, and database connections only from authorized application hosts. Allow legitimate return traffic through state tracking, restrict administrative access to trusted management paths, and deny other inbound access by default. Exact rules depend on the deployment and required services.

---
## 5.10 Basic Concepts of Cryptography
Cryptography uses mathematical mechanisms to protect information and communications. Confidentiality prevents unauthorized reading, integrity detects unauthorized changes, authentication verifies identity or message origin, and non-repudiation refers to evidence of an action or signature under an appropriate trust and key-management model. Availability is also a security objective, but encryption does not itself prevent service outages. Plaintext is original data; ciphertext is encrypted data. Algorithms are generally public; security depends on appropriate keys, implementation and assumptions rather than secrecy of the algorithm.

### 5.10.1 Symmetric and asymmetric cryptography
Symmetric encryption uses a shared secret key for encryption/decryption. AES is a widely used block cipher, with a 128-bit block size and key sizes 128, 192 or 256 bits. ChaCha20 is a stream cipher. A cipher mode or construction defines how larger messages are protected. Authenticated encryption with associated data (AEAD), such as AES-GCM or ChaCha20-Poly1305, provides confidentiality and integrity for plaintext plus integrity of associated metadata. Correct nonce management is essential; reusing nonces in constructions that require uniqueness can destroy security. ECB mode reveals repeated block patterns and is unsuitable for ordinary message encryption. DES and 3DES are legacy technologies and should not be selected for new secure systems.

Asymmetric cryptography uses a public/private key pair. Public-key encryption protects a message for the private-key holder; digital signatures allow verification using a public key; key agreement lets parties derive a shared secret. RSA can support encryption and signatures through different secure schemes; elliptic-curve mechanisms commonly support efficient signatures and key agreement. Public-key operations are typically more expensive than symmetric encryption. Hybrid systems authenticate or establish a shared secret with asymmetric mechanisms and protect bulk data using symmetric authenticated encryption. Never treat raw textbook RSA or hand-designed ciphers as production security.

### 5.10.2 Classical ciphers and educational RSA
A substitution cipher replaces symbols while a transposition cipher permutes their positions. Caesar cipher shifts each alphabet symbol by $k$: $E_k(x)=(x+k)\bmod26$ and $D_k(y)=(y-k)\bmod26$. These classical ciphers illustrate cryptographic ideas but are not secure for modern communications.

> [!example]- Encrypt `NETWORK` with Caesar shift 3.
> Map A to D, B to E, and so on, wrapping around after Z. `NETWORK` becomes `QHWZRUN`. Decryption subtracts 3 from each letter. Only 26 possible shifts exist, so exhaustive search is trivial.

Textbook RSA chooses distinct primes $p,q$, computes $n=pq$ and $\phi(n)=(p-1)(q-1)$, selects $e$ relatively prime to $\phi(n)$, and finds $d$ with $ed\equiv1\pmod{\phi(n)}$. For an illustrative integer $m<n$, encryption computes $c=m^e\bmod n$ and decryption computes $m=c^d\bmod n$. Real RSA requires adequate key sizes, secure padding/encoding such as OAEP for encryption or PSS for signatures, and reviewed libraries.

> [!example]- Use toy RSA with $p=5,q=11,e=3,m=7$. Find public/private exponents and ciphertext.
> $n=55$, $\phi(n)=40$, and $\gcd(3,40)=1$. Choose $d=27$ because $3\times27=81\equiv1\pmod{40}$.
> Ciphertext $c=7^3\bmod55=343\bmod55=13$. Decryption $13^{27}\bmod55=7$. The public key is $(55,3)$ and toy private exponent is 27. These tiny numbers are only for hand calculations.

### 5.10.3 Hashes, MACs and signatures
A cryptographic hash maps arbitrary input to a fixed-size digest and aims for preimage, second-preimage and collision resistance. Hashes are not encryption and have no decryption key. SHA-256 is a common secure hash; MD5 and SHA-1 are unsuitable for collision-sensitive security use. A checksum or CRC is for accidental error detection, not adversarial integrity. A plain hash of a message sent alongside it does not authenticate it because an attacker can replace both.

A message authentication code (MAC), such as HMAC-SHA-256, uses a shared secret to authenticate data and detect modifications. A digital signature uses a private key to sign and a corresponding public key to verify; it can provide evidence verifiable by parties that do not share the private key. Signatures do not encrypt message contents. Password storage requires a salted, deliberately expensive password hashing/KDF scheme such as Argon2id, scrypt, bcrypt or an appropriately configured PBKDF2, not simply a fast unsalted SHA-256 digest. Salts are unique nonsecret values that prevent identical passwords from producing identical stored hashes and reduce precomputed attacks.

| Mechanism | Confidentiality | Integrity/authentication | Key model |
|---|---|---|---|
| Encryption alone | Yes, when secure | Not necessarily | Symmetric or public key |
| AEAD | Yes | Yes under shared key | Symmetric |
| Plain hash | No | No authenticated origin by itself | None |
| HMAC | No | Yes under shared key | Symmetric |
| Digital signature | No | Yes under verified public key | Asymmetric |

### 5.10.4 Key exchange, certificates and secure communication
Diffie-Hellman key agreement allows parties to derive a shared secret from private exponents and exchanged public values. In the classical finite-field illustration, Alice sends $A=g^a\bmod p$ and Bob sends $B=g^b\bmod p$; both derive $g^{ab}\bmod p$. Unauthenticated DH does not prevent a man-in-the-middle attack. Authenticated key exchange combines key agreement with identity authentication. Ephemeral DH/ECDH can provide forward secrecy against later compromise of a long-term authentication key, assuming ephemeral secrets are erased and protocol assumptions hold.

> [!example]- Calculate toy Diffie-Hellman with $p=23,g=5,a=6,b=15$.
> Alice sends $5^6\bmod23=8$. Bob sends $5^{15}\bmod23=19$. Alice computes $19^6\bmod23=2$ and Bob computes $8^{15}\bmod23=2$. They derive the same illustrative secret. Real parameters must be secure and authenticated; this toy group is not secure.

Public key infrastructure (PKI) uses certificates and trust anchors to associate identities with public keys. A certificate authority signs a certificate; a client validates the chain and intended identity. TLS uses authenticated key establishment, key derivation and symmetric record protection. IPsec secures IP-layer communication: ESP can provide encryption and integrity/authentication, while AH provides authentication/integrity without encryption and has limitations with address translation. IPsec can operate in transport or tunnel mode and is commonly associated with VPNs. Encryption at one layer does not necessarily protect the data after it is decrypted at an authorized endpoint.

---
## 5.11 Exam and Interview Revision
### Common questions
- Explain DNS hierarchy, recursive versus iterative resolution, resource records and DDNS.
- Compare Telnet and SSH; explain NVT and option negotiation.
- Draw email architecture; compare SMTP, POP3 and IMAP; explain MIME.
- Describe FTP control/data connections and active/passive operation; distinguish SFTP and FTPS.
- Explain WWW and HTTP messages, methods, status codes, caching and persistent connections.
- Explain SNMP manager, agent, MIB and operations; compare SNMP versions.
- Describe Bluetooth Classic/LE, piconets and scatternets; explain firewalls and cryptographic primitives.

### Interview checks
| Question | Key answer |
|---|---|
| What happens when you enter a URL? | Name resolution if needed, route/link resolution, transport/TLS setup or reuse, HTTP exchange, rendering and additional fetches. |
| Does DNS always use UDP? | No; TCP is supported, and encrypted DNS transports also exist. |
| What is the difference between DNSSEC and DoH? | Signed-data authenticity/integrity vs encrypted communication with a resolver. |
| HTTP 401 vs 403? | Authentication credentials required/invalid vs request refused, often authorization failure. |
| Why is HTTP/3 built over UDP? | QUIC implements secure reliable multiplexed streams and congestion control over a deployable datagram transport. |
| Why is HTTP called stateless if websites have sessions? | Request semantics are independent; applications add session state through cookies or tokens. |
| Why are passwords hashed rather than encrypted? | Verification need not recover the original password; salted slow password hashing raises guessing cost. |
| Is Base64 encryption? | No; anyone can reverse the encoding without a key. |
| Is a digital signature the same as encryption with a private key? | No; signatures use dedicated algorithms/encodings and provide verifiable authenticity, not secrecy. |
| Firewall vs WAF? | General traffic policy vs specialized HTTP application inspection. |

**Connections:** [[01 - Data Communication]] · [[02 - Data Link Layer and Medium Access]] · [[03 - Network Layer]] · [[04 - Transport Layer]]

## Related files
- [[01 - Data Communication]]
- [[02 - Data Link Layer and Medium Access]]
- [[03 - Network Layer]]
- [[04 - Transport Layer]]
- [[Computer Networks Syllabus]]
- [[01 - Database System Architecture]]
- [[02 - Relational Query Languages and Database Design]]
- [[03 - Storage Strategies]]
- [[04 - Transaction Processing]]
- [[05 - Database Security]]
- [[06 - Advanced Topics]]
- [[Database Management System Syllabus]]
- [[Semester 06 Syllabus]]
- [[Research Methodology Syllabus]]

[[05 - Application Layer#Application Layer|Go to top]]

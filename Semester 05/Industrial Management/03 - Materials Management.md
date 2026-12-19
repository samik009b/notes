---

subject: Industrial Management
Studied: true
revised: 0
Weightage: HIGH
Comments: EOQ numericals are important, omitting other numericals and focusing on theory
Links:
---

> Check [[#Related files]]

# Materials Management

## 3.1 Materials management

**Materials management** integrates planning, procurement, receipt, storage, movement and control of materials. It ensures the right quality and quantity at the right time and place, from the right source and at economical cost. Materials include raw materials, components, WIP, finished goods, consumables, spares and tools. The aim is to minimize total materials cost without disrupting operations or quality—not simply to buy at the lowest price.

### 3.1.1 Functions and importance

| Function | Purpose |
|---|---|
| Planning | Estimate requirements, quantity and timing. |
| Purchasing | Select suppliers, negotiate and procure. |
| Receiving and inspection | Verify delivery quantity, quality and condition. |
| Storekeeping | Safeguard, locate, preserve and issue materials. |
| Inventory control | Balance availability against investment and holding cost. |
| Standardization and simplification | Reduce unnecessary variety and improve interchangeability. |
| Material handling | Move materials safely and economically. |
| Value analysis | Meet required functions at minimum overall cost. |
| Surplus/scrap disposal | Recover value and release space and capital. |

Efficient management reduces stockouts, interruptions, excess stock, deterioration, pilferage and emergency purchases. It improves working capital, quality, delivery reliability and profitability. Materials often form a large share of product cost, so procurement and inventory savings matter.

### 3.1.2 Relationship with other departments

| Department | Coordination |
|---|---|
| Production/PPC | Schedules, consumption, requirements and timely supply. |
| Design/engineering | Specifications, drawings, alternatives and BOM. |
| Quality control | Acceptance standards and inspection. |
| Finance/accounts | Budgets, payments, valuation and working capital. |
| Sales/marketing | Demand forecasts and customer commitments. |
| Maintenance | Spares, tools and consumables. |

Coordination is essential: a cheap but late or defective purchase can raise total production cost.

## 3.2 Purchase management

Purchasing/procurement obtains required materials, equipment, supplies and services from external sources, coordinating with production, finance, quality and stores.

### 3.2.1 Objectives

- Ensure continuous supply in required quantity and quality.
- Obtain competitive prices and suitable delivery/payment terms without sacrificing reliability.
- Develop dependable suppliers and reduce supply risk.
- Minimize procurement costs, duplicate orders and unnecessary purchases.
- Keep accurate records and coordinate with users, stores and accounts.

### 3.2.2 Purchasing systems

| Basis | Centralized | Decentralized |
|---|---|---|
| Authority | Central purchasing department | Individual plants/departments |
| Advantages | Bulk discounts, uniform standards, bargaining power, specialist buyers | Fast local decisions, flexibility and knowledge of local needs/suppliers |
| Disadvantages | Possible delay and weak response to local needs | Duplicated effort, weaker bargaining, inconsistent prices/standards |
| Suitable for | Common bulk requirements across units | Urgent, specialized or geographically dispersed needs |

### 3.2.3 Purchase procedure

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Identify requirement] --> B[Approve purchase requisition]
    B --> C[Identify suppliers]
    C --> D[Request quotations or tenders]
    D --> E[Compare offers and select supplier]
    E --> F[Issue purchase order]
    F --> G[Follow up delivery]
    G --> H[Receive and inspect materials]
    H --> I{Accepted?}
    I -->|No| J[Reject or seek replacement]
    J --> G
    I -->|Yes| K[Record receipt and store]
    K --> L[Verify invoice and authorize payment]
    L --> M[Close order and maintain records]
```

Check requisitions for approval, specification, stock and required date. Compare quotations by total cost, quality, delivery, taxes, freight, warranty, discounts and supplier performance. Issue the PO, follow up, inspect receipts, and verify order, receipt and invoice (three-way matching) before payment.

### 3.2.4 Terms and forms

| Document/term | Purpose |
|---|---|
| Purchase requisition (PR) | Internal authorized request with quantity, specification and date. |
| Request for quotation (RFQ) | Requests supplier prices, lead time and terms. |
| Tender | Formal offer under stated conditions. |
| Comparative statement | Side-by-side offer comparison. |
| Purchase order (PO) | Authorized order listing items, quantity, price, delivery and terms. |
| Delivery note/challan | Supplier's dispatch document. |
| Goods received note (GRN) | Records receipts, quantity and condition. |
| Inspection report | Records acceptance, rejection and discrepancies. |
| Invoice | Supplier's payment claim. |
| Earnest money | Bid deposit discouraging tender withdrawal; distinct from performance security. |
| Lead time | Time from ordering until material is available for use. |

## 3.3 Storekeeping

Storekeeping is the custody, preservation, recording and issue of materials so authorized users receive correct items and quantities on time.

### 3.3.1 Functions of storekeeping

1. Receive materials, check documents and arrange inspection.
2. Classify, code, label and locate items.
3. Store with suitable equipment and conditions; prevent damage, theft, fire and deterioration.
4. Issue only against authorized requisitions; record receipts, issues, returns and transfers.
5. Maintain balances and stock-level/reorder alerts; inform purchasing.
6. Verify stock, reconcile discrepancies and identify surplus or obsolete items.
7. Use space and handling equipment economically; coordinate with purchasing, production and accounts.

### 3.3.2 Classification of stores

Stores may be classified by material (raw, finished, WIP, tools, spares, consumables, scrap), conditions (open, covered, temperature-controlled, hazardous) or organization.

| Factor | Centralized stores | Decentralized stores |
|---|---|---|
| Meaning | One principal store serves all departments | Separate stores near departments |
| Advantages | Supervision and control; less duplication and buffer stock; economical staff, space and equipment | Faster local issue; less internal transport; local flexibility |
| Disadvantages | Longer travel/waiting, congestion; central failure affects many | Duplicate stock/staff/equipment; harder control and inconsistent records |
| Suitable for | Compact plants or standardized high-value stock | Large/dispersed plants with specialized or frequent needs |

### 3.3.3 Storage equipment and applications

| Equipment | Application |
|---|---|
| Shelves/cabinets; bins/drawers | Small tools, packaged items, nuts, bolts, bearings. |
| Pallets and pallet racks | Cartons and heavy unit loads handled by forklift. |
| Cantilever racks | Pipes, timber and steel bars. |
| Drums, barrels and tanks | Liquids and compatible chemicals, with containment. |
| Silos/hoppers | Cement, grain and other bulk materials. |
| Crates/boxes/containers | Fragile or transportable goods. |
| Cold storage/insulated cabinets | Perishable or temperature-sensitive items. |
| Open yard | Weather-resistant bulky materials and structural steel. |

### 3.3.4 Store records

| Record | Information |
|---|---|
| Bin/stock card | Item, location, receipt, issue and balance quantities; usually near item and kept by storekeeper. |
| Stores ledger | Quantities and monetary values; maintained by stores accounting or system. |
| Material requisition/issue note | Authorized demand and quantity issued. |
| Material return note | Unused/excess material returned. |
| Stock transfer note | Movement between storage locations. |
| GRN/inspection report | Receipt and acceptance status. |
| Stock verification report | Physical counts and differences from records. |

### 3.3.5 Difference between Bin Card and Stores Ledger

| Basis | Bin Card | Stores Ledger |
|---|---|---|
| Maintained by | Stores department | Cost department |
| Records | Quantity received, issued and balance | Quantity and monetary value received, issued and balance |
| Entries | Immediately after each receipt, return or issue | After bin-card recording; may use period summaries |
| Responsibility | Storekeeper responsible for physical discrepancies | Ledger officer not responsible for physical stock |
| Use | Cannot give inventory valuation for accounts | Supports inventory valuation and Profit and Loss Account |

### 3.3.6 Codification of stores

Codification gives each material a unique, systematic identifier. It prevents ambiguity and duplicate entries and improves ordering, recording, retrieval and analysis. Systems include alphabetic, numeric, alphanumeric and decimal/group codes; e.g. `RM-ST-012` may mean raw material, steel, item 012. Codes should be unique, consistent, short, expandable and independent of temporary supplier or price attributes. Barcodes and RFID encode identifiers electronically; they are technologies, not classification systems.

## 3.4 Inventory control

Inventory supports production, maintenance and customer demand. **Inventory control** decides how much and when to order or produce, and what stock to hold, balancing service against total cost. Objectives include uninterrupted production, service, low cost and working capital, prevention of losses/obsolescence, accurate records and efficient storage.

### 3.4.1 Inventory costs and stock levels

| Cost | Meaning |
|---|---|
| Purchase | Unit price × quantity. |
| Ordering | Administrative, procurement and receiving cost per order. |
| Holding/carrying | Capital, storage, insurance, deterioration and obsolescence per unit/time. |
| Shortage | Lost sales, stoppage, emergency order or back-order penalty. |

**Safety stock (SS)** buffers uncertainty. **Reorder level (ROL)** is the inventory position triggering an order, not order quantity. With constant demand $d$ and lead time $L$, $ROL=dL+SS$.

Traditional stock-level problems use:

$$\begin{aligned}ROL&=\text{Maximum usage}\times\text{Maximum lead time}\\\text{Minimum stock}&=ROL-(\text{Normal usage}\times\text{Normal lead time})\\\text{Maximum stock}&=ROL+Q-(\text{Minimum usage}\times\text{Minimum lead time})\end{aligned}$$

Average stock is often minimum stock + $Q/2$; some questions define it as the mean of minimum and maximum. Follow the problem's convention. Danger level commonly uses normal/average consumption × emergency lead time.

> [!example]- MAKAUT 2022–23 Q3 (B24): Maximum, minimum and normal use = 300, 180 and 190 units/day; lead periods = 10–15 days, normal 13 days; $Q=2,000$. Find stock levels.
> $ROL=300(15)=4,500$ units.
>
> Minimum $=4,500-190(13)=2,030$; maximum $=4,500+2,000-180(10)=4,700$ units.

#### Selective Inventory Control

Selective inventory control classifies items by value, importance, availability or consumption and applies different control intensity. This concentrates attention while controlling cost and maintaining supply.

| Method | Classification basis | Classes |
|---|---|---|
| ABC | Annual consumption value | High, moderate, low |
| VED | Criticality | Vital, essential, desirable |
| HML | Unit price | High, medium, low |
| FSN | Movement | Fast, slow, non-moving |
| SDE | Procurement difficulty | Scarce, difficult, easy |
| XYZ | Value held in stock | X high, Y medium, Z low |
| GOLF | Supply source | Government, ordinary, local, foreign (common classroom expansion) |
| SOS | Seasonality | Seasonal, off-seasonal |

It reduces carrying/procurement costs and shortages, protects critical supply and focuses management effort. ABC–VED or ABC–XYZ matrices combine financial with operational importance or variability.

### 3.4.2 Economic Order Quantity (EOQ) — Wilson's model

**EOQ** minimizes annual ordering plus holding cost under known constant demand, constant lead time/costs, instantaneous receipt, no shortages and no quantity discounts.

Let $D$ be annual demand, $S$ ordering cost/order, $H$ annual holding cost/unit, $C$ unit price, $i$ carrying-cost fraction and $Q$ order quantity. If holding cost is a price fraction, $H=iC$. Average stock is $Q/2$ and orders/year are $D/Q$.

$$\text{Ordering cost}=\frac{DS}{Q},\qquad \text{Holding cost}=\frac{HQ}{2}$$

$$TC(Q)=DC+\frac{DS}{Q}+\frac{HQ}{2}$$

Since purchase cost $DC$ is constant, differentiate relevant cost:

$$\frac{dTC}{dQ}=-\frac{DS}{Q^2}+\frac{H}{2}=0$$

$$\boxed{Q^*=\sqrt{\frac{2DS}{H}}=\sqrt{\frac{2DS}{iC}}}$$

Orders/year = $D/Q^*$; interval = $Q^*/D$ years (or working days/year ÷ orders/year). Match annual demand and annual holding cost units.

> [!example]- MAKAUT 2022–23 Q11 (B25): Semi-annual order of 24,000 units at ₹20; carrying cost 15%, ordering cost ₹12. Find EOQ and orders/year.
> $D=2(24,000)=48,000$, $H=.15(20)=₹3$, $S=₹12$.
>
> $$Q^*=\sqrt{\frac{2(48,000)(12)}{3}}\approx620\text{ units},\qquad N=48,000/619.68\approx77.46\text{ orders/year}$$
>
> This is a theoretical rate, about 77–78 literal orders; a final order may be adjusted.

### 3.4.3 EOQ with planned shortages (back-order inventory model)

If shortages are allowed and fully backordered, shortage cost trades off against holding cost. Let $B$ be annual shortage cost/unit and $M$ maximum positive stock per cycle. Under constant demand and instantaneous replenishment, average positive stock is $M^2/(2Q)$ and average backlog is $(Q-M)^2/(2Q)$.

$$TC_{rel}=\frac{DS}{Q}+\frac{HM^2}{2Q}+\frac{B(Q-M)^2}{2Q}$$

Minimizing gives $HM=B(Q-M)$, hence $M=QB/(H+B)$ and:

$$\boxed{Q_b^*=\sqrt{\frac{2DS}{H}\frac{H+B}{B}}}$$

Maximum backlog $=Q_b^*H/(H+B)$. As shortage cost rises, the result approaches basic EOQ. This model does not cover permanent lost sales without modification.

> [!example]- MAKAUT 2023–24 Q7 (B26): Demand 1,250/month; $S=₹50$, price ₹5, carrying rate 10%, back-order cost $B=₹7.50$/unit/year. Find EOQs and peak levels.
> $D=15,000$, $H=.10(5)=₹.50$.
>
> $$Q^*=\sqrt{\frac{2(15,000)(50)}{.50}}\approx1,732$$
>
> $$Q_b^*=\sqrt{3,000,000\frac{.50+7.50}{7.50}}\approx1,789$$
>
> Maximum stock $=1,789(7.5/8)\approx1,677$; maximum backlog $=1,789(.5/8)\approx112$ units.

### 3.4.4 Replenishment model

- **Continuous review (Q-system):** Monitor inventory position; order fixed $Q$ at ROL. Position = on-hand + on-order − backorders.
- **Periodic review (P-system):** Review at fixed intervals and order to a target; quantity varies. Safety stock covers review interval plus lead time.
- **Finite-rate replenishment (production/EPQ):** Stock builds gradually while consumed, as in batch manufacturing; unlike instantaneous EOQ.

### 3.4.5 Two-bin inventory control

Divide stock into a **working bin** and **reserve bin**. Issue from the working bin; when empty, order and use reserve during lead time. On receipt, replenish reserve first. Reserve covers expected lead-time demand plus safety stock.

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Issue from working bin] --> B{Working bin empty?}
    B -->|No| A
    B -->|Yes| C[Place replenishment order]
    C --> D[Issue from reserve bin]
    D --> E[Receive new stock]
    E --> F[Restore reserve then working bin]
    F --> A
```

Simple and inexpensive for frequent low-value items such as screws or stationery; it reduces recording but depends on correct bin sizes and reliable supply. Demand surges or delays can exhaust reserve. It is a visual reorder-point method, not universal inventory planning.

### 3.4.6 ABC analysis

ABC classifies by **annual consumption value = annual usage × unit cost**, not unit price alone. A small number of A items often accounts for most expenditure.

| Class | Approx. item count | Approx. annual value | Control |
|---|---:|---:|---|
| A | 10% | 70% | Strict control, accurate records, frequent review, reliable suppliers. |
| B | 20% | 20% | Moderate periodic control. |
| C | 70% | 10% | Simple controls and economical ordering. |

Percentages are illustrative, not universal. Procedure: calculate values, sort descending, compute cumulative value/item percentages, classify and set controls. ABC focuses effort on financial significance but ignores criticality and supply risk.

> [!example]- Supplementary: Classify P, Q, R, S with values ₹70,000, ₹20,000, ₹6,000, ₹4,000 at 70% and 90% cutoffs.
> Total ₹100,000: P cumulative 70% = A; Q 90% = B; R 96% and S 100% = C. Item-count shares need not equal the illustrative 10/20/70.

### 3.4.7 Other selective inventory analysis methods

| Method | Basis | Classes / use |
|---|---|---|
| VED | Operational criticality | Vital, essential, desirable; spares/medical stock. |
| HML | Unit price | High, medium, low; authorization/security. |
| FSN | Movement | Fast, slow, non-moving; dead-stock detection. |
| SDE | Procurement difficulty | Scarce, difficult, easy; supply control. |
| XYZ | Stock value (traditional) | X high, Y medium, Z low; modern use may mean demand variability. |
| GOLF | Supply source | Government, ordinary, local, foreign (common expansion; terminology varies). |
| SOS | Supply seasonality | Seasonal, off-seasonal. |

For QB question A14, GOLF is the expected source classification. Modern systems also use demand forecasting, safety-stock optimization, cycle counting, barcode/RFID and ERP records.

## 3.5 Material Requirements Planning (MRP)

**MRP** converts the master production schedule for finished goods into time-phased component and raw-material quantities and dates. It mainly plans **dependent demand**, derived from end-product requirements.

### 3.5.1 Inputs, processing and outputs

```mermaid
%%{init: {"flowchart": {"curve": "step"}}}%%
flowchart TD
    A[Master production schedule] --> D[MRP processor]
    B[Bill of materials] --> D
    C[Inventory records and lead times] --> D
    D --> E[Netting and lot sizing]
    E --> F[Lead time offset and BOM explosion]
    F --> G[Planned purchase and production orders]
    F --> H[Reschedule or exception reports]
```

The three inputs are:

- **Master production schedule (MPS):** finished products, quantities and dates.
- **Bill of materials (BOM):** product structure and parent-component quantities.
- **Inventory records:** stock, scheduled receipts, safety stock, lot sizes, lead times and commitments.

MRP calculates gross requirements, subtracts stock and scheduled receipts (**netting**), applies lot-sizing rules, offsets for lead time and explodes parent releases into component requirements. Basic MRP assumes capacity is available; capacity requirements planning checks this.

> [!example]- Supplementary: 100 P due in week 5; each P needs 2 A and 3 B. P has 1-week lead time, no stock; A stock 30, B stock 60; components each have 1-week lead time. Lot-for-lot.
> Release 100 P in week 4. Components are needed in week 4: A gross 200, net 170; B gross 300, net 240. Release 170 A and 240 B in week 3.

### 3.5.2 Applications, benefits and software packages

MRP supports assembly, automotive, electronics, machinery, purchasing and production scheduling. Outputs include planned orders, purchase requisitions, work orders and exception/rescheduling reports. Benefits include fewer shortages and excess stock, better delivery and coordination, and early warning of shortages.

MRP depends on accurate BOMs, inventory and lead-time data; errors propagate, while frequent changes cause schedule nervousness. **MRP II** adds capacity, finance and other manufacturing resources. **ERP** integrates manufacturing with sales, finance and procurement. Examples of packages with MRP capabilities include SAP S/4HANA, Oracle Fusion Cloud Supply Chain Planning, Microsoft Dynamics 365 Supply Chain Management, Odoo and ERPNext; these are illustrative, not a comparison of current releases.

## Related files
- [[01 - Introduction and Organization Management]]
- [[02 - CPM and PERT]]
- [[04 - Production Planning and Control]]

[[03 - Materials Management#Materials Management|Go to top]]

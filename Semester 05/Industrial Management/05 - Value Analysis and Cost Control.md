---

subject: Introduction to Industrial Management
Studied: true
revised: 0
weightage: LOW
Comments: Easy theoritical chapter
Links:
---

> Check [[#Related files]]

# Value Analysis and Cost Control
## 5.1 Value Analysis (VA)
Value Analysis is a systematic cost-reduction technique that examines the design, materials, manufacturing process, function and cost of each component of an existing product to eliminate unnecessary costs without reducing its utility, quality or reliability.

It was developed by Lawrence D. Miles at General Electric, USA, in 1947. The objective is not simply to make a cheaper product, but to achieve the required function at the lowest reasonable cost.

### 5.1.1 Important Terms
- **Value:** the relationship between the function or utility of a product and its cost. $\text{Value} = \frac{\text{Function or Utility}}{\text{Cost}}$.
- **Function:** the purpose served by a product or component, preferably expressed using a verb and a noun, such as 'support load'.
- **Cost:** the expenditure incurred in producing or acquiring a product.
- **Worth:** the lowest estimated cost of satisfactorily performing a required function.
- **Unnecessary cost:** expenditure that does not contribute to required function, quality, useful life or appearance.

Value can be increased by reducing cost while retaining function, improving function at the same cost, or improving function proportionately more than cost.

### 5.1.2 Types of Value
| Type | Meaning |
|---|---|
| Cost value | Cost of manufacturing the product or component. |
| Use value | Ability to perform a useful function or service. Also called functional value. |
| Esteem value | Desirability arising from appearance, quality or prestige. |
| Exchange value | Value obtained by exchanging or selling the product. |

### 5.1.3 Types of Functions
| Function | Meaning | Example: paint on a ship |
|---|---|---|
| Primary | Essential purpose of the product. | Prevent corrosion. |
| Secondary | Additional supporting purpose. | Identify the shipping company. |
| Tertiary | Further supplementary purpose. | Provide an attractive appearance. |

### 5.1.4 Value Analysis Procedure
The process is divided into three broad stages: Blast, Create and Refine. A multidisciplinary team involving design, purchasing, production, quality control and finance performs the analysis.

```mermaid
%%{init: {'flowchart': {'curve': 'step'}}}%%
flowchart TD
    subgraph B[Blast]
        A1[Identify the product] --> A2[Collect relevant information] --> A3[Define functions]
    end
    subgraph C[Create]
        A4[Generate alternatives] --> A5[Evaluate alternatives]
    end
    subgraph R[Refine]
        A6[Develop best alternative] --> A7[Implement and verify]
    end
    A3 --> A4
    A5 --> A6
```

1. Identify the product or component with scope for improvement and sufficient future demand.
2. Collect drawings, specifications, process details, manufacturing costs and market information.
3. Identify its functions, assign costs to them and locate high-cost or poor-value areas.
4. Generate alternative materials, designs and manufacturing methods through brainstorming.
5. Evaluate alternatives for technical feasibility, cost, quality and reliability.
6. Develop the best alternative using detailed designs, estimates and prototypes.
7. Implement the approved alternative and measure actual savings and functional performance.

### 5.1.5 Tests for Value Analysis
Each component is questioned to determine whether its cost is justified:
- Does it contribute to the value of the finished product? Is its cost proportional to its function?
- Can any features be combined or eliminated without affecting requirements?
- Can a better design, cheaper material or more economical process be used?
- Can a standard component be used instead of a specially manufactured one?
- Are the tools and manufacturing methods suitable for the production quantity?
- Is the selling price reasonable? Can the component be purchased from another supplier at a lower cost?

A **function-cost matrix** relates the costs of components to the functions they perform, helping identify expensive functions. FAST (Function Analysis System Technique) is another tool that represents logical relationships between functions through 'how' and 'why' questions.

### 5.1.6 Importance and Conditions of Application
VA simplifies products, reduces production costs, improves material and process selection, increases utility and profitability, and encourages cooperation between departments. It can often be performed with existing staff and relatively little expenditure.

It is particularly useful when production costs are high, profit margins decline, competitors offer cheaper products, expensive materials become scarce, or products contain complicated designs and unnecessary components. Products with continuing demand and significant potential savings are preferred.

---
## 5.2 Value Engineering (VE)
Value Engineering applies the principles of value analysis during the design or premanufacturing stage to achieve the required functions economically before unnecessary costs become part of the product.

| Basis | Value Analysis | Value Engineering |
|---|---|---|
| Stage | Existing product | Design and development |
| Approach | Corrective | Preventive |
| Objective | Remove existing unnecessary cost | Avoid introducing unnecessary cost |
| Flexibility | Limited by existing design and facilities | Greater freedom to select design and materials |

### 5.2.1 Five Phases of Value Engineering
A commonly used five-phase job plan is:
1. Information phase: collect requirements, costs and functional information.
2. Creative (speculation) phase: generate possible alternatives without premature criticism.
3. Evaluation (analysis) phase: compare ideas and select technically and economically viable ones.
4. Development phase: prepare designs, cost estimates and validation of selected alternatives.
5. Recommendation (presentation) phase: present the proposal for approval and subsequent implementation.

---
## 5.3 DARSIRI Method
DARSIRI is a seven-step method of systematically performing value analysis.

| Step | Meaning | Purpose |
|---|---|---|
| D | Data collection | Gather specifications, costs and process details. |
| A | Analysis | Study functions, costs and poor-value areas. |
| R | Record of ideas | Record possible improvement ideas. |
| S | Speculation | Explore and expand alternatives creatively. |
| I | Investigation | Check feasibility, cost and functional performance. |
| R | Recommendation | Present the best alternative for approval. |
| I | Implementation | Apply the approved change and verify results. |

---
## 5.4 Value Analysis Case Studies
> [!example]- Case 1: Replacement of a die-cast cover
> General Electric replaced a die-cast cover with a stamped cover. The cover's required function was retained, but a more economical manufacturing process was adopted. This resulted in annual savings of $39,000.

> [!example]- Case 2: Standardization of fasteners (illustrative)
> A manufacturer uses specially designed bolts costing ₹20 each. VA identifies that standard bolts costing ₹12 can satisfy the same strength, fit and safety requirements. After testing, the manufacturer adopts the standard bolts.
>
> For 10,000 bolts, savings = $(20-12)\times 10,000 =$ ₹80,000, before any changeover costs. The required function remains unchanged while the cost falls.

---
## 5.5 Waste Management
Industrial waste is unwanted material or non-value-adding consumption of resources generated during industrial operations. Waste management aims to prevent waste, recover useful resources and safely handle unavoidable waste.

### 5.5.1 Types and Sources of Waste
| Type | Sources |
|---|---|
| Solid waste | Scrap metal, rejected components, packaging and ash. |
| Liquid waste | Wastewater, used lubricants, chemical effluents. |
| Gaseous waste | Smoke, exhaust gases and process emissions. |
| Hazardous waste | Toxic chemicals, contaminated oils and other dangerous residues. |
| Resource and process waste | Excess stock, idle labour, inefficient machinery, energy losses and unnecessary movements. |

The seven common lean production wastes are transportation, inventory, motion, waiting, overproduction, overprocessing and defects (TIMWOOD).

### 5.5.2 Waste Reduction Methods
- Reduce waste at its source through improved design, process control and accurate production planning.
- Reuse materials, tools and packaging; recycle suitable scrap and recover useful by-products.
- Prevent defects through quality control and maintain machinery to reduce breakdowns and leaks.
- Improve plant layout and inventory control to avoid unnecessary movement, waiting and excess stock.
- Segregate waste at its source, treat harmful residues and arrange safe disposal of unrecoverable waste.

---
## 5.6 Cost Control
Cost control is the process of setting cost standards, measuring actual expenditure, identifying deviations and taking corrective action to keep costs within approved limits without compromising required quality.

### 5.6.1 Methods of Cost Control
| Method | Description |
|---|---|
| Budgetary control | Set expenditure budgets and compare actual costs against them. |
| Standard costing | Establish standard costs and investigate differences between standard and actual costs. |
| Material cost control | Control purchasing, stock, material issues and scrap through inventory records and checks. |
| Labour cost control | Use work study, supervision, time records and suitable incentives; restrict unnecessary overtime. |
| Overhead control | Review indirect expenses periodically and eliminate avoidable expenditure on utilities and services. |
| Value analysis | Eliminate costs that do not contribute to required product functions. |

### 5.6.2 Important Guidelines
Set realistic cost targets, assign responsibility for expenditure, maintain accurate cost records and compare actual performance with standards regularly. Investigate significant deviations and correct their causes instead of applying indiscriminate cost cuts. Maintain safety, quality and reliability while reviewing the effectiveness of corrective measures.

Cost control maintains expenditure within predetermined limits, whereas cost reduction seeks a lasting decrease in unit cost without sacrificing required performance.

## Related files
- [[01 - Introduction and Organization Management]]
- [[02 - CPM and PERT]]
- [[03 - Materials Management]]
- [[04 - Production Planning and Control]]

[[05 - Value Analysis and Cost Control#Value Analysis and Cost Control|Go to top]]

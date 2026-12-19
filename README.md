# Supply Chain Performance & Optimization Analysis | SQL

## Project Overview

This project focuses on analysing supply chain operational performance using SQL and SQLite. It explores product profitability, supplier performance, inventory levels, transportation efficiency, production and product quality.

Using a dataset of 100 records and 24 attributes, the project addresses 14 business-driven questions to identify operational patterns, evaluate key performance indicators (KPIs), and translate analytical findings into actionable business recommendations.

## Business Problem

Efficient supply chain management requires businesses to balance shipping costs, delivery timelines, inventory availability, supplier performance, production efficiency and product quality.

Without structured analysis, identifying operational inefficiencies and areas requiring improvement can be challenging.

This project uses SQL-based analysis to examine these operational factors, uncover potential performance gaps and support informed business decision-making.

## Project Objectives

- Evaluate transportation modes and shipping routes based on cost and delivery time.
- Analyse product revenue, estimated profitability and SKU-level performance.
- Assess supplier performance through order contribution, defect rates and manufacturing lead times.
- Examine inventory levels in relation to sales and recorded order quantities.
- Identify product categories with higher manufacturing lead times and defect rates.
- Develop actionable recommendations based on analytical findings.

## Dataset Summary

| Attribute | Details |
|---|---|
| Total Records | 100 |
| Total Columns | 24 |
| Database | SQLite |
| Table Name | `supply_chain` |
| Missing Values | 0 |
| Duplicate Records | 0 |
| Duplicate SKUs | 0 |

**Key Features:**

- **Product Performance:** SKU, Product Type, Price, Revenue Generated, Manufacturing Costs.
- **Supplier & Production:** Supplier Name, Production Volumes, Manufacturing Lead Time, Inspection Results, Defect Rates.
- **Inventory & Sales:** Stock Levels, Order Quantities, Number of Products Sold, Availability.
- **Shipping & Logistics:** Transportation Modes, Shipping Carriers, Shipping Times, Shipping Costs, Routes.

## Tools & Technologies

- **SQL:** Data exploration, KPI calculations, aggregation and business analysis.
- **SQLite:** Database management and query execution.
- **DB Browser for SQLite:** Database creation, data import and SQL execution.
- **GitHub:** Project documentation and version control.
- **Gamma AI:** Assisted presentation creation.

## Project Workflow

1. **Business Problem Definition:** Identified the supply chain operational challenges and defined the analytical objectives.
2. **Data Import & Exploration:** Imported the dataset into SQLite and examined its structure and attributes.
3. **Data Quality Assessment:** Checked missing values, duplicate records and SKU uniqueness.
4. **KPI Development:** Calculated relevant performance indicators to evaluate supply chain operations.
5. **SQL Business Analysis:** Developed 14 business-driven queries to investigate operational performance.
6. **Insights & Recommendations:** Consolidated analytical findings into five business areas and developed actionable recommendations.
7. **Documentation & Presentation:** Prepared a detailed project report and a presentation summarising the analysis.

## Business Analysis Using SQL

Developed 14 business-driven SQL queries covering:

1. Transportation mode efficiency and cost-time balance.
2. Shipping carrier performance for road transportation.
3. Revenue performance by product category.
4. Estimated profitability by product type.
5. Manufacturing lead time by product type.
6. Top revenue-generating SKUs within each category.
7. Defect rate comparison across product types.
8. Supplier performance based on defect rates and manufacturing lead times.
9. Defect rates across inspection outcomes.
10. Supplier contribution to total ordered quantities and quality performance.
11. High-selling products with below-average stock levels.
12. Order quantity versus stock level gaps.
13. Shipping costs across transportation routes.
14. Production volume and defect rate comparison across product categories.

## SQL Concepts Applied

- Aggregate Functions: `SUM()`, `AVG()`, `COUNT()`, `MIN()`, `MAX()`
- Filtering & Grouping: `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`
- Conditional Logic: `CASE WHEN`
- Common Table Expressions (CTEs)
- Subqueries
- Window Functions: `RANK()`, `AVG() OVER()`
- `CROSS JOIN`

## Key Business Insights

- **Inventory Performance:** Several high-selling products had below-average stock levels, indicating potential inventory risks.
- **Shipping & Logistics:** Road transportation recorded the lowest exploratory cost-time index, while Carrier C had the shortest average road shipping time.
- **Supplier Performance:** Supplier 1 contributed the highest share of ordered quantities and recorded the lowest average defect rate.
- **Production & Quality:** Haircare recorded the highest average manufacturing lead time and defect rate, while skincare had the highest production volume.
- **Product Profitability:** Skincare generated the highest revenue and estimated profit among the product categories.

## Business Recommendations

The findings were translated into recommendations across five operational areas:

1. **Inventory Optimisation:** Prioritise stock monitoring for high-selling and high-revenue SKUs and review order-stock gaps to support replenishment planning.
2. **Shipping Efficiency:** Evaluate transportation modes, carriers and high-cost routes to identify opportunities for improving logistics efficiency.
3. **Supplier Performance:** Monitor supplier dependency and work with suppliers showing higher defect rates and manufacturing lead times.
4. **Production & Quality Improvement:** Investigate manufacturing delays, strengthen inspection processes and monitor defects in high-volume production categories.
5. **Product Profitability:** Sustain skincare's performance, monitor haircare's operational challenges and explore opportunities to improve cosmetics revenue.

## Repository Structure

```text
Supply-Chain-Performance-Optimization/
│
├── README.md
│
├── Business_Problem/
│   └── Business_Problem_Statement.pdf
│
├── Dataset/
│   └── supply_chain.db
│
├── SQL/
│   ├── 01_Data_Exploration.sql
│   ├── 02_Data_Quality_Assessment.sql
│   ├── 03_KPI_Analysis.sql
│   └── 04_Business_Analysis.sql
│
├── Project_Report/
│   └── Supply_Chain_Project_Report.pdf
│
└── Presentation/
    └── Supply_Chain_Project_Presentation.pptx
```

## Getting Started

To reproduce the analysis:

1. Clone or download this repository.
2. Install [DB Browser for SQLite](https://sqlitebrowser.org/).
3. Open the supplied `supply_chain.db` database.
4. Navigate to the **Execute SQL** tab.
5. Open and execute the SQL scripts in the `SQL` folder.
6. Refer to the project report and presentation for analytical findings and business recommendations.

## Limitations & Assumptions

- The analysis is based on a relatively small dataset of 100 records and should not be generalised to an entire supply chain.
- The $170,000 revenue benchmark is an assumed comparison threshold, not a verified company target.
- Profitability is estimated as revenue generated minus the available cost field; its exact definition has not been independently verified.
- The units of defect rates and monetary values were not independently verified.
- The cost-time index is an exploratory comparison calculated by multiplying average shipping cost by average shipping time.
- Findings represent observed patterns and associations, not proven causal relationships.

## Support & Contributions

For questions, suggestions or improvements, feel free to open an issue in this repository. Constructive feedback and contributions are welcome.

## Maintainer

Created and maintained as part of my Data Analytics portfolio.

---

## Thank You for Visiting!

Thanks for taking the time to explore this project! If you found it useful or interesting, feel free to ⭐ **star this repository** and share your feedback.

Your support is appreciated!

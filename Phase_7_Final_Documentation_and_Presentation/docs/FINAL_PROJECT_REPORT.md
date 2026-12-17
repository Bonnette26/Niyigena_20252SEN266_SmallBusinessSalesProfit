# FINAL PROJECT REPORT
## Small Business Sales and Profit Tracking System Using Oracle PL/SQL

**Student:** NIYIGENA Bonnette  
**Student ID:** 20252SEN266  
**Group:** I  
**Institution:** Adventist University of Central Africa (AUCA)  
**Course:** INSY 8311 – Database Development with PL/SQL  
**Instructor:** Eric Maniraguha  
**Academic Year:** 2026–2027  
**Database Platform:** Oracle Database 26ai Free  
**Operating System:** Windows 11  

---

## Abstract

This project presents the design and implementation of a Small Business Sales and Profit Tracking System using Oracle Database and PL/SQL. The system is intended to help a small business organize product, supplier, customer, user, sales, sale-detail, expense, and audit information in a centralized relational database. The work covers business-process modeling, data sourcing and normalization, Oracle Pluggable Database (PDB) setup, relational schema development, data validation, PL/SQL programming, database security, audit logging, performance-related SQL analysis, and business reporting.

The Online Retail dataset from the UCI Machine Learning Repository was selected as the project's public research and data-preparation source. It contains 541,909 transaction records. The project also implements an operational business schema with sample and test records. The complete public dataset has not been imported into the final operational business tables; therefore, the dashboard figures represent the current implemented database records and must not be interpreted as results calculated from all 541,909 source records.

The innovation component is a Microsoft Power BI dashboard connected to Oracle Database in Import mode. It presents total sales, estimated gross profit, expenses, net profit, and sales-related visualizations. The reported values are Total Sales of 47,086.09, Estimated Gross Profit of 14,915.47, Total Expenses of 145,000.00, and Net Profit of -130,084.53. These are project-defined monitoring measures, not audited financial statements.

**Keywords:** Oracle Database, PL/SQL, small business, sales tracking, inventory, expenses, audit logging, Power BI.

---

## 1. Introduction

Small businesses need dependable records to manage products, customers, suppliers, sales, stock, and operating expenses. When information is kept in notebooks or disconnected spreadsheets, business owners may find it difficult to retrieve accurate records, monitor inventory, compare sales, and understand business performance.

This project develops a database-driven solution for organizing selected small-business operations. Oracle Database provides the relational data store, while PL/SQL supports business operations, calculations, validation, and selected automation. Database constraints and triggers help enforce rules, and audit logging records selected denied or controlled operations. Power BI is used to summarize information in a dashboard.

The project is organized into eight phases, from initial research and proposal through final documentation and presentation.

### 1.1 Background

A centralized database can improve how business information is stored and retrieved. Relational tables connect related records through primary and foreign keys. PL/SQL procedures and functions can encapsulate repeatable business logic, while constraints and triggers help protect data integrity. Reporting tools can then present summarized information for decision-making.

### 1.2 Problem Statement

Small businesses may face challenges in recording daily sales, tracking product quantities, recording expenses, and calculating business performance. Manual or disconnected records can lead to inconsistent information, duplication, missing records, and time-consuming reporting.

The project addresses these challenges by implementing a centralized Oracle database with selected PL/SQL operations, validation rules, audit logging, and a reporting dashboard.

### 1.3 Main Objective

To design and implement a database-driven system that supports small-business sales, inventory, expense management, and estimated profitability monitoring using Oracle Database and PL/SQL.

### 1.4 Specific Objectives

1. Design a relational database for selected business operations.
2. Organize product, supplier, customer, and user information.
3. Record sales transactions and their individual details.
4. Maintain product stock information.
5. Record business expenses.
6. Calculate sales revenue and project-defined profit measures.
7. Develop PL/SQL procedures, functions, cursors, and packages.
8. Apply database constraints, triggers, access controls, and audit logging.
9. Prepare reports and a Power BI dashboard for business monitoring.
10. Document the project phases, implementation, tests, and limitations.

### 1.5 Scope

The system focuses on the database and reporting functions represented in the repository. It includes eight main business tables, selected PL/SQL operations, validation and audit features, analytical SQL examples, and a Power BI dashboard. It is an academic project and does not claim to be a complete commercial accounting or point-of-sale platform.

---

## 2. Research and Data Source

### 2.1 Selected Dataset

The selected public dataset is **Online Retail**, created by Daqing Chen and published through the UCI Machine Learning Repository.

- Dataset: Online Retail
- Creator: Daqing Chen
- Records: 541,909
- Variables: 8
- Period covered: 1 December 2010 to 9 December 2011
- Format: Excel workbook
- License: Creative Commons Attribution 4.0 International (CC BY 4.0)
- DOI: https://doi.org/10.24432/C5BW33
- Official page: https://archive.ics.uci.edu/dataset/352/online+retail

The dataset includes invoice numbers, product descriptions, quantities, invoice dates, unit prices, customer identifiers, and country information. It is useful for studying transaction records and preparing a retail-oriented data model.

### 2.2 Dataset Limitations

The source dataset does not provide all information required for complete business profitability analysis. In particular, it does not contain complete product purchase-cost records or the operational expenses of the business. Additional documented cost and expense information is needed for more complete financial reporting.

### 2.3 Important Implementation Distinction

The project distinguishes between:

- **The source-data model:** the research and normalization work based on the Online Retail dataset.
- **The operational business schema:** the Oracle tables designed for the small-business system.

These are related stages of the project but are not identical schemas. The complete 541,909-row Online Retail dataset has not been imported into the final operational business tables. The operational tables currently contain sample and test records used to demonstrate the database structure and selected operations. Consequently, the current dashboard totals describe those implemented records, not the complete UCI dataset.

---

## 3. Methodology and Project Phases

The project followed a phased development approach.

### Phase 0: Research and Proposal

The initial phase identified the business problem, established the project objectives, reviewed relevant sources, selected a public dataset, and prepared the proposal and research documentation.

### Phase I: Business Process Modeling

Business processes were represented using BPMN and UML artifacts. These diagrams help describe the intended sales workflow and the interactions between system users and business operations. The editable diagrams and exported images are stored under the business-process documentation folder.

### Phase II: Data Sourcing and Normalization

The Online Retail dataset was examined and used as the source for data preparation and normalization. The project includes an ERD, data dictionary, and normalization documentation. These artifacts explain the source-data structure and the effort to reduce duplication and improve consistency.

### Phase III: Oracle Database Environment

The Oracle environment was prepared using Oracle Database 26ai Free. A project Pluggable Database was created and configured with a dedicated administrative schema and supporting database objects.

- PDB: `I_20252SEN266_BONNETTE_SBS_DB`
- Administrative user: `BONNETTE_ADMIN`

The repository contains scripts for PDB creation, user setup, tablespaces, archive-log configuration, and verification. Credentials are intentionally not included in the repository.

### Phase IV: Tables, Data Loading, and Validation

The operational relational schema was created using DDL scripts. Constraints, indexes, and views were added to support data integrity and retrieval. The data-loading workflow includes a staging table, cleaning operations, and loading into the business tables.

The staging-table creation script prepares the staging structure; importing a workbook into that table is a separate data-import step. The repository includes screenshots documenting staging-data import and subsequent validation activities. The final operational tables contain sample/test business records and should not be described as a complete import of the 541,909 source rows.

### Phase V: PL/SQL Development

The project includes procedures for selected business operations, including adding products, updating stock, recording expenses, recording sales, and cancelling sales. Functions support revenue, profit, sale-total, product-stock, and stock-validation calculations. A sales-reporting package organizes related reporting functionality. Analytical SQL examples include ranking, previous-period comparison, and running totals.

The repository contains source scripts and test artifacts. However, its Phase VII documentation explicitly notes that compilation and runtime verification of the copied Phase V scripts remain pending following an Oracle database recovery issue. Earlier screenshots are historical development evidence and should not be treated as proof that every current copied script was recompiled successfully.

During a later demonstration session, selected items were checked in the active database: the project PDB connection was confirmed, the revenue function returned 47,086.09, and the sales cursor procedure displayed records successfully. A sale-recording demonstration was attempted but was denied by the business-day trigger and recorded in the audit log. These selected checks do not establish that every script in the repository has passed a fresh full compilation and test cycle.

### Phase VI: Advanced Programming, Security, and Auditing

This phase added business-day validation, audit logging, simple triggers, and a compound trigger. The compound sales trigger checks whether a sales operation is permitted under the configured business-day rule. When an operation is denied, the audit procedure records the event. The audit procedure uses an autonomous transaction so the audit entry can be committed independently of the denied business operation.

The project also includes access-control checks, database constraint checks, SQL trace files, and TKPROF-related analysis artifacts. The code review of selected sales and product procedures found static SQL with parameter values and no use of dynamic SQL constructs in those reviewed procedures. This is a code-inspection result, not a full penetration test or a guarantee that every part of a larger application is immune to SQL injection.

### Phase VII: Documentation, Innovation, and Presentation

The final phase organized the repository, technical scripts, screenshots, pipeline diagram, Power BI dashboard, and final presentation. This report consolidates the project's purpose, design, implementation, results, and limitations.

---

## 4. System Analysis and Database Design

### 4.1 Main Database Tables

The operational system contains eight main tables:

| Table | Purpose |
|---|---|
| SUPPLIERS | Stores supplier information. |
| CUSTOMERS | Stores customer information. |
| USERS | Stores system-user information. |
| PRODUCTS | Stores product descriptions, prices, stock quantities, and supplier references. |
| SALES | Stores general sales transaction information. |
| SALE_DETAILS | Stores the products, quantities, and unit prices associated with each sale. |
| EXPENSES | Stores business expense records. |
| AUDIT_LOG | Stores selected activity and denied-operation records. |

### 4.2 Relationships

The database uses primary keys and foreign keys to connect related records. Suppliers are associated with products; customers and users are associated with sales; sales are associated with sale details; and sale details reference products. These relationships support referential integrity and reduce unnecessary duplication.

The ERD and data dictionary in the repository provide the detailed entity and attribute documentation.

### 4.3 Integrity Constraints

The schema includes primary-key, foreign-key, unique, NOT NULL, and check constraints. Examples of check rules include non-negative product costs and selling prices, non-negative stock quantities, positive sale-detail quantities, and allowed sales-status values. These rules help prevent invalid records from being stored.

---

## 5. PL/SQL Implementation

### 5.1 Stored Procedures

The project includes procedures for selected business activities:

- Adding products.
- Updating product stock.
- Recording expenses.
- Recording sales.
- Cancelling sales.
- Displaying sales through a cursor.

The sales-recording procedure uses transaction-control logic, validates the requested quantity, checks product stock, creates the sale and its detail, and updates stock. It uses a savepoint and rollback handling for error cases. The procedure does not commit the caller's transaction automatically.

### 5.2 Functions

Functions provide reusable calculations and validation. The repository includes functions for calculating revenue, estimated profit, sale totals, retrieving product stock, and validating stock availability.

The revenue function was queried during a demonstration and returned **47,086.09** for the current database records.

### 5.3 Cursors and Packages

An explicit cursor is used to retrieve and display sales records. The sales-reporting package groups related reporting functions and bulk-processing logic. Package compilation depends on its referenced functions being available and valid first.

### 5.4 Exception and Transaction Handling

The project uses validation and exception-handling logic to manage invalid operations. Savepoints and rollback operations are used in the sales procedure to protect the transaction when an error occurs. The audit mechanism is designed to preserve selected denial records independently.

---

## 6. Security, Triggers, and Audit Logging

### 6.1 Business-Day Validation

A business-day validation function is used by the compound sales trigger to decide whether a sales operation is allowed under the project's configured rule. When the rule denies an operation, the trigger raises an application error.

### 6.2 Audit Logging

The audit procedure inserts records into AUDIT_LOG. The autonomous transaction design allows the audit record to be committed even when the business operation itself is rejected and rolled back.

During the demonstration, an attempted sales insertion was denied by the compound trigger with application error ORA-20073. The corresponding denied INSERT activity was recorded in AUDIT_LOG. This demonstrates the configured denial-and-audit path; it does not demonstrate a successful sale insertion.

### 6.3 Access Control

The limited database account was checked for role and system privileges. The observed configuration included CREATE SESSION and SELECT on PRODUCTS, with no role membership or direct UPDATE/DELETE grants found in the checks performed. An UPDATE attempt was also blocked by the configured business-rule trigger with ORA-20072. That particular result demonstrates trigger-based business-rule denial, not an ORA-01031 privilege-denial test.

### 6.4 SQL Injection-Related Review

The reviewed product and sales procedures use static SQL and parameter values. Searches of those procedure sources found no EXECUTE IMMEDIATE or DBMS_SQL usage. This reduces risk in the reviewed code paths, but no complete penetration test was performed and no claim is made that the entire system has undergone comprehensive security testing.

---

## 7. Reporting and Power BI Innovation

### 7.1 Dashboard Overview

The innovation component is a Microsoft Power BI dashboard connected to the Oracle project PDB. The dashboard imports data from PRODUCTS, SALES, SALE_DETAILS, EXPENSES, and CUSTOMERS. It includes KPI cards and visualizations such as monthly sales trends, best-selling products, and current stock by product.

### 7.2 Connection Mode

The dashboard uses **Import mode**. It is not a live-streaming dashboard and is not configured as DirectQuery. Updated Oracle data becomes visible in Power BI after a successful data refresh.

### 7.3 Reported KPI Values

The dashboard values checked against Oracle queries were:

| KPI | Value |
|---|---:|
| Total Sales | 47,086.09 |
| Estimated Gross Profit | 14,915.47 |
| Total Expenses | 145,000.00 |
| Net Profit | -130,084.53 |

The negative net-profit result indicates that the reported expenses exceed the estimated gross-profit measure in the current imported data.

### 7.4 Financial Measure Definitions

The project uses simplified, project-defined measures for monitoring. The net-profit KPI is calculated as:

**Net Profit = Estimated Gross Profit − Total Expenses**

The revenue and profit functions were aligned with the dashboard's current aggregation logic. These figures should be treated as academic project metrics, not complete accounting statements. The source dataset does not supply all actual product purchase costs and operating expenses. In the staging-to-operational loading logic, purchase cost may be estimated as 70% of average selling price; this is an assumption for demonstration, not verified supplier purchase-cost data.

The dashboard imports EXPENSES as a separate table without a confirmed relationship in the documented Power BI model. This model limitation should be considered when interpreting the visuals and measures.

---

## 8. Testing and Results

Testing evidence is organized in the repository by project phase. It includes screenshots and SQL scripts for PDB verification, table and constraint creation, referential integrity, data loading, procedure and function demonstrations, triggers, audit logging, access-control checks, and dashboard refresh.

### 8.1 Database Environment

The active session was checked using the Oracle session context. The demonstrated connection reported the project PDB `I_20252SEN266_BONNETTE_SBS_DB` and user `BONNETTE_ADMIN`.

### 8.2 Selected PL/SQL Demonstrations

- The revenue function returned 47,086.09.
- The sales cursor procedure displayed sales records and completed successfully in the demonstration.
- A sales-recording attempt was denied by the configured business-day trigger.
- The denied sales INSERT attempts were recorded in AUDIT_LOG.

### 8.3 Security and Integrity Checks

The repository includes evidence for product table constraints, limited-user privileges, trigger-based operation denial, sales denial audit records, and static SQL review of selected procedures.

### 8.4 Power BI Refresh

The Power BI dashboard was refreshed successfully during the demonstration. The KPI values displayed after refresh matched the corresponding Oracle aggregation results at that time.

### 8.5 Verification Qualification

The repository contains both historical screenshots and current scripts. Because the Phase VII documentation records that a fresh compilation/runtime verification of the copied Phase V scripts remains pending, the project report distinguishes selected demonstrated operations from a complete re-test of every repository script. A final clean-environment test cycle should be completed before claiming that all scripts compile and run successfully.

---

## 9. Limitations

1. The complete 541,909-row Online Retail dataset has not been imported into the final operational business tables.
2. The source dataset does not provide complete product purchase costs or operating expenses.
3. Some purchase-cost values are estimated for demonstration and are not verified supplier costs.
4. The operational database contains sample and test records; dashboard values therefore describe the current project records.
5. Power BI uses Import mode and requires refresh to retrieve updated database data.
6. EXPENSES is documented as a separate imported Power BI table without a confirmed relationship.
7. A fresh full compilation and runtime verification of all copied Phase V scripts remains pending, as noted in the project documentation.
8. Selected code inspection is not equivalent to a comprehensive security audit or penetration test.
9. The project is an academic database prototype and is not a complete production accounting system.

---

## 10. Recommendations and Future Improvements

1. Complete a fresh compilation and execution cycle for every current PL/SQL script in dependency order.
2. Document the exact method used to import the Excel source into the staging table, including column mapping and row-count validation.
3. If the full source dataset is required, complete and validate its import into the intended data model before presenting full-dataset analysis.
4. Replace estimated purchase costs with documented supplier purchase-cost records.
5. Review the Power BI data model and establish a suitable relationship or measure design for EXPENSES.
6. Add additional validation tests for sales, returns, stock updates, and expense records.
7. Keep database credentials outside the public repository.
8. Maintain a clear distinction between historical screenshots, current test results, sample records, and production-like data.

---

## 11. Conclusion

The Small Business Sales and Profit Tracking System demonstrates how Oracle Database and PL/SQL can be used to organize selected small-business operations. The project includes a relational business schema, data integrity constraints, stored procedures, functions, cursor-based reporting, a sales-reporting package, triggers, business-day validation, audit logging, and SQL analysis artifacts. It also demonstrates an Oracle-connected Power BI dashboard for summarizing current project data.

The work provides a structured academic prototype for sales, stock, and expense monitoring. The current dashboard reports total sales of 47,086.09, estimated gross profit of 14,915.47, expenses of 145,000.00, and net profit of -130,084.53 for the implemented records. These values are project-defined measures and are not based on a completed import of the entire UCI Online Retail dataset.

The project has established the main database and reporting components, while also identifying work that should be completed before making stronger claims about full-system verification. In particular, a fresh full compilation and runtime test of the copied Phase V scripts, explicit staging-import documentation, and stronger source-cost data are recommended. With these qualifications addressed, the system can provide a more reliable foundation for small-business record management and performance monitoring.

---

## References

1. Bar-Gill, S., Brynjolfsson, E., & Hak, N. (2024). Helping small businesses become more data-driven: A field experiment on eBay. *Management Science, 70*(11), 7345–7372. https://doi.org/10.1287/mnsc.2021.02026
2. Chen, D. (2015). *Online Retail* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33
3. Intuit. (2026, June 17). *Set up and track your inventory in QuickBooks Online.* https://quickbooks.intuit.com/learn-support/en-us/help-article/inventory-management/set-track-inventory-quickbooks-online/L22FZLBGN_US_en_US
4. Mintah, C., Gabir, M., Aloo, F., & Ofori, E. K. (2022). Do business records management affect business growth? *PLOS ONE, 17*(3), e0264135. https://doi.org/10.1371/journal.pone.0264135
5. National Institute of Statistics of Rwanda. (2025). *Integrated Business Enterprise Survey (2023).* https://statistics.gov.rw/statistical-publications/business-establishment-finance-trade/business-establishment-finance-trade/integrated-business-enterprise-survey-2023
6. Oracle. (n.d.). *Server-side programming: PL/SQL, Java, and JavaScript.* Oracle AI Database 26ai Concepts. https://docs.oracle.com/en/database/oracle/oracle-database/26/cncpt/server-side-programming.html

---

## Appendix: Repository Evidence

The supporting implementation and evidence are maintained in the project repository:

- Database setup: `Phase_7_Final_Documentation_and_Presentation/database/setup/`
- DDL, DML, and tests: `Phase_7_Final_Documentation_and_Presentation/database/`
- PL/SQL source: `Phase_7_Final_Documentation_and_Presentation/plsql/`
- Business-process and design documentation: `Phase_7_Final_Documentation_and_Presentation/docs/`
- Phase VI report: `Phase_7_Final_Documentation_and_Presentation/docs/phase6_report.pdf`
- Power BI dashboard: `Phase_7_Final_Documentation_and_Presentation/innovation/Small_Business_Sales_Profit_Dashboard.pbix`
- Dashboard screenshot: `Phase_7_Final_Documentation_and_Presentation/innovation/screenshots/powerbi_dashboard.png`
- Screenshots and test evidence: `Phase_7_Final_Documentation_and_Presentation/screenshots/`

**Repository:** https://github.com/Bonnette26/Niyigena_20252SEN266_SmallBusinessSalesProfit

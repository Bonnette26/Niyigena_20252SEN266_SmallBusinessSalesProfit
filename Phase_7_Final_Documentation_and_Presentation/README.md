# Small Business Sales and Profit Tracking System Using Oracle PL/SQL

## Project Information

- **Student:** NIYIGENA Bonnette
- **Student ID:** 20252SEN266
- **Group:** I
- **Institution:** Adventist University of Central Africa (AUCA)
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Academic Year:** 2026–2027
- **Database:** Oracle Database 26ai Free
- **Operating System:** Windows 11

## 1. Project Overview

The Small Business Sales and Profit Tracking System is a database project developed to help small businesses manage products, sales, stock, expenses, and profit-related information.

The system uses Oracle Database and PL/SQL to organize business data, enforce database rules, automate operations, generate reports, and maintain audit records.

Power BI is used as an innovation tool to present business information through an interactive dashboard.

## 2. Problem Statement

Small businesses may experience difficulties tracking sales, monitoring stock, recording expenses, and calculating profit accurately.

When business information is managed manually or stored in disconnected records, it can become difficult to maintain accurate information and make informed decisions.

This project addresses these challenges through a centralized database system and reporting dashboard.

## 3. Project Objectives

- Design and implement a structured relational database.
- Manage products, customers, sales, sale details, and expenses.
- Apply database constraints to maintain data integrity.
- Develop PL/SQL procedures, functions, and packages.
- Implement triggers and audit logging.
- Analyze SQL execution using trace files.
- Present business performance through Power BI.

## 4. Dataset and Data Source

The project uses the **Online Retail** dataset from the UCI Machine Learning Repository as its research and data preparation source.

- **Dataset:** Online Retail
- **Creator:** Daqing Chen
- **Records:** 541,909
- **Variables:** 8
- **Period:** December 1, 2010 – December 9, 2011
- **File:** `data/raw/Online Retail.xlsx`
- **File size:** Approximately 22.62 MiB
- **License:** CC BY 4.0
- **Dataset DOI:** https://doi.org/10.24432/C5BW33
- **Official source:** https://archive.ics.uci.edu/dataset/352/online+retail

The dataset card and source documentation are available in `data/` and `docs/research/`.

**Important design note:** The Phase II normalized data model represents the research dataset. The operational Oracle database developed in Phase IV is the business system schema. They are related through the project workflow, but they are not identical database schemas.

## 5. Project Development Phases

### Phase 0 – Research and Proposal
- Identified the business problem.
- Reviewed the dataset and documented its source.
- Prepared the project proposal and research log.

Location: `docs/research/` and `docs/proposal/`

### Phase I – Business Process Modeling
- Prepared BPMN business process diagrams.
- Developed UML models to describe system activities.

Location: `docs/business_process/`

### Phase II – Data Sourcing and Normalization
- Examined the raw Online Retail dataset.
- Prepared the normalized source data model.
- Created the ERD and data dictionary.
- Documented the normalization process.

Location: `docs/design/`

### Phase III – Oracle Database Environment
- Created the project Pluggable Database (PDB).
- Configured the database user and tablespaces.
- Prepared database verification scripts.

Location: `database/setup/`

### Phase IV – Tables, Data Loading, and Validation
- Created database tables.
- Applied primary keys, foreign keys, unique and check constraints.
- Created indexes and views.
- Prepared staging and data cleaning scripts.
- Loaded and validated data.
- Tested constraints and referential integrity.

Locations: `database/ddl/`, `database/dml/`, `database/tests/`, and `queries/phase4/`

### Phase V – PL/SQL Development
- Developed five procedures for business operations.
- Developed five functions for calculations and validation.
- Created the sales reporting package.
- Prepared analytical queries using RANK, LAG, and SUM OVER.
- Included function and procedure test scripts.

Location: `plsql/`

### Phase VI – Advanced Programming and Auditing
- Implemented business-day validation.
- Developed audit logging.
- Created simple and compound triggers.
- Tested access restrictions.
- Examined SQL execution using trace files and TKPROF-related analysis.
- Documented SQL injection protection using bind variables.

Related files: `plsql/triggers/`, `queries/01_phase6_test_queries.sql`, `trace/`, and `docs/phase6_report.pdf`.

### Phase VII – Final Documentation and Presentation
- Organized project documentation and scripts.
- Prepared the data pipeline diagram.
- Integrated the Power BI dashboard.
- Prepared the final presentation.
- Consolidated screenshots and supporting evidence.

## 6. Database Environment and Setup

The project uses the following PDB:

`I_20252SEN266_BONNETTE_SBS_DB`

The administrative database user is:

`BONNETTE_ADMIN`

The setup scripts are located in `database/setup/`.

Recommended setup order:

1. `01_create_pdb.sql`
2. `02_create_user.sql`
3. `03_tablespaces.sql`
4. `04_archive_log.sql`
5. `05_verify.sql`

The PDB creation script prompts for the administrator password. Do not commit database passwords or other private credentials to GitHub.

## 7. Running the Database Scripts

Before running scripts:

1. Start the Oracle Database service.
2. Connect to the correct project PDB.
3. Confirm that the database user has the required privileges.
4. Review scripts before execution.

Recommended implementation order:

1. Run the database setup scripts when creating a new environment.
2. Run the DDL scripts in `database/ddl/`.
3. Run the DML and data loading scripts in `database/dml/`.
4. Run database validation scripts in `database/tests/`.
5. Execute the PL/SQL procedures and functions.
6. Compile the sales reporting package after its dependencies.
7. Run the PL/SQL test scripts in `tests/`.
8. Review the Phase VI trigger and audit scripts.
9. Execute the relevant query scripts in `queries/`.

**Caution:** Some data cleaning and loading scripts modify database records and may commit transactions. Review their contents and use an appropriate test environment before execution.

## 8. PL/SQL Features

The project includes:

- Stored procedures for product management, stock updates, expenses, sales, and sale cancellation.
- Functions for revenue, profit, stock, sale totals, and stock validation.
- A sales reporting package with bulk sales processing.
- Analytical SQL using ranking, previous-period comparison, and running totals.
- Simple and compound triggers.
- Business-day validation and audit logging.

The SQL files and test scripts are included in the repository. Compilation and runtime verification of the copied Phase V scripts remain pending until the Oracle database recovery issue is resolved. Earlier screenshots document development activities and should not be treated as proof of successful recompilation of the current copies.

## 9. Security and Auditing

Phase VI introduces database controls and auditing features.

These include:

- Business-day restrictions.
- Audit records for relevant database operations.
- Trigger-based controls on product operations.
- Limited database privileges for restricted users.
- Bind-variable-based SQL execution.

The Phase VI report and screenshots provide supporting documentation.

## 10. Innovation: Power BI Dashboard

The project includes a Power BI dashboard located at:

`innovation/Small_Business_Sales_Profit_Dashboard.pbix`

The dashboard connects to the Oracle PDB using:

`localhost:1521/I_20252SEN266_BONNETTE_SBS_DB`

The documented connection uses Import mode. Refresh the dataset after database changes.

The dashboard includes:

- Total Sales
- Estimated Gross Profit
- Total Expenses
- Net Profit
- Monthly sales trend
- Best-selling products
- Current stock by product

### Documented KPI Results

| KPI | Value |
|---|---:|
| Total Sales | 47,086.09 |
| Estimated Gross Profit | 14,915.47 |
| Total Expenses | 145,000.00 |
| Net Profit | -130,084.53 |

The negative net profit indicates that the recorded expenses exceed the estimated gross profit in the documented dataset.

Dashboard details and measures are documented in `innovation/README.md`.

## 11. Data Pipeline

The pipeline diagram is available at:

- `docs/pipeline/data_pipeline.png`
- `docs/pipeline/data_pipeline.mmd`

It illustrates the relationship between the research dataset, data preparation, the normalized source model, the operational Oracle database, PL/SQL processing, audit logging, and Power BI reporting.

## 12. Tests and Evidence

The repository includes:

- Database constraint and validation scripts.
- PL/SQL function and procedure test scripts.
- Phase VI test queries.
- SQL trace output files.
- Screenshots from project development phases.
- Power BI dashboard screenshot.
- Phase VI technical report.

Test scripts are provided for verification. Successful execution should be confirmed in the Oracle environment.

## 13. Repository Structure

```text
Phase_7_Final_Documentation_and_Presentation/
│
├── data/
│   ├── dataset_card.md
│   └── raw/
│
├── database/
│   ├── setup/
│   ├── ddl/
│   ├── dml/
│   ├── tests/
│   └── README.md
│
├── docs/
│   ├── research/
│   ├── proposal/
│   ├── business_process/
│   ├── design/
│   ├── pipeline/
│   ├── presentation/
│   └── phase6_report.pdf
│
├── innovation/
│   ├── Small_Business_Sales_Profit_Dashboard.pbix
│   ├── screenshots/
│   └── README.md
│
├── plsql/
│   ├── procedures/
│   ├── functions/
│   ├── packages/
│   ├── analytics/
│   └── triggers/
│
├── queries/
│   └── phase4/
│
├── screenshots/
├── tests/
├── trace/
└── README.md

















## 14. Challenges and Future Improvements

Some challenges encountered during development included database connection and recovery issues, data cleaning, database privilege management, and Oracle–Power BI integration.

Future improvements include:
- Completing compilation and runtime verification of all PL/SQL scripts.
- Adding more detailed business reports.
- Improving dashboard refresh automation.
- Expanding user access controls and audit reporting.

## 15. References

Chen, D. (2015). *Online Retail* [Dataset]. UCI Machine Learning Repository. https://doi.org/10.24432/C5BW33

Oracle. (n.d.). *Oracle Database documentation*. https://docs.oracle.com/en/database/

Microsoft. (n.d.). *Power BI documentation*. https://learn.microsoft.com/en-us/power-bi/

## 16. Final Presentation

The final presentation is available at:

`docs/presentation/Phase7_Final_Presentation.pptx`

It contains 10 slides summarizing the project.

## 17. GitHub Repository

https://github.com/Bonnette26/Niyigena_20252SEN266_SmallBusinessSalesProfit




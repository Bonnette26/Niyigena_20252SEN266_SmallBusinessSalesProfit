# Project Proposal
## Small Business Sales and Profit Tracking System Using Oracle PL/SQL

### 1. Project Information
- Student: NIYIGENA Bonnette
- Student ID: 20252SEN266
- Course: INSY 8311 – Database Development with PL/SQL
- Instructor: Eric Maniraguha
- Academic Year: 2026–2027
- Group: I

### 2. Background and Problem Statement
Many small businesses experience difficulties managing daily business transactions. Common challenges include manual sales recording, poor stock tracking, inaccurate profit calculations, weak expense monitoring, and difficulties generating financial reports.

This project addresses these challenges through a customized Oracle PL/SQL database system.

### 3. Project Objectives

#### Main Objective
To develop an Oracle PL/SQL-based system for managing products, customers, suppliers, sales, expenses, inventory, and profit calculations.

#### Specific Objectives
1. Design a relational database for business operations.
2. Automate sales recording and stock updates.
3. Calculate sales revenue, expenses, and profit.
4. Generate business performance reports.
5. Maintain an audit trail of important database changes.

### 4. Proposed Solution
The proposed system integrates:
- Product and supplier management.
- Customer and user management.
- Sales transaction management.
- Inventory tracking.
- Expense recording.
- Profit calculations.
- Database auditing.

### 5. Research and Dataset
The main secondary dataset selected was the UCI Online Retail dataset.

- Creator: Daqing Chen
- Repository: UCI Machine Learning Repository
- Records: 541,909
- License: CC BY 4.0
- Source: https://archive.ics.uci.edu/dataset/352/online+retail

The dataset contains historical retail transactions. It does not directly provide all purchase costs and operating expenses needed for complete profit analysis.

### 6. Proposed Database Design
The initial design identified eight main tables:
1. SUPPLIERS
2. CUSTOMERS
3. USERS
4. PRODUCTS
5. SALES
6. SALE_DETAILS
7. EXPENSES
8. AUDIT_LOG

The tables support business operations and maintain relationships through primary and foreign keys.

### 7. Planned PL/SQL Features
- Procedures for business operations.
- Functions for financial calculations.
- Cursors for retrieving records.
- Packages for organizing related program units.
- Triggers for automated rules and auditing.
- Exception handling for invalid operations.

### 8. Innovation
Microsoft Power BI was selected as the analytics dashboard tool. The planned dashboard connects to Oracle and presents sales, estimated gross profit, expenses, net profit, monthly trends, product performance, and stock information.

### 9. Expected Outcomes
The expected outcome was a working Oracle relational database supported by PL/SQL business logic, financial reports, auditing, and an interactive analytics dashboard.

### 10. Limitations and Future Improvements
The original dataset does not contain all business cost information. Access to actual small-business records depends on permission. Future improvements include enhanced access control, additional financial reports, multi-branch support, and sales forecasting.

### 11. References
See the research log and data sources documentation in `docs/research/` for the project's research references and source details.

### 12. Original Phase 0 Material
The initial project proposal was developed during Phase 0. The original presentation is available in the Phase 0 project folder:

`Phase_0_Research_Proposal/Presentation/presentation.md`

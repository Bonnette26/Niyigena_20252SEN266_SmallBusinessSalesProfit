# Power BI Innovation – Small Business Sales and Profit Tracking System

## 1. Overview
The innovation component of this project is an interactive Power BI dashboard connected to the Oracle Database 26ai Free PDB.

The dashboard helps business users monitor sales, estimated gross profit, expenses, net profit, product performance, and stock levels.

## 2. Technology Used
- Power BI Desktop
- Oracle Database 26ai Free
- Oracle PDB: I_20252SEN266_BONNETTE_SBS_DB
- Connection mode: Import

## 3. Database Connection
Power BI connects to the Oracle database using:

- Server: localhost:1521
- Service name: I_20252SEN266_BONNETTE_SBS_DB
- Database user: BONNETTE_ADMIN

Credentials are stored privately in Power BI and are not included in this repository.

## 4. Imported Tables
The dashboard uses the following Oracle tables:
- PRODUCTS
- SALES
- SALE_DETAILS
- EXPENSES
- CUSTOMERS

## 5. Dashboard KPIs
The dashboard includes:

- Total Sales: 47,086.09
- Estimated Gross Profit: 14,915.47
- Total Expenses: 145,000.00
- Net Profit: -130,084.53

These figures were checked against Oracle SQL aggregation queries.

## 6. Dashboard Visualizations
The dashboard contains:
- Monthly Sales Trend
- Best-Selling Products
- Current Stock by Product
- KPI cards for sales, estimated gross profit, expenses, and net profit

## 7. Data Relationships
The Power BI data model includes:
- SALES connected to SALE_DETAILS
- SALE_DETAILS connected to PRODUCTS
- SALES connected to CUSTOMERS

EXPENSES is imported as a separate table without a confirmed relationship.

## 8. How to Open the Dashboard
1. Install Power BI Desktop.
2. Open `Small_Business_Sales_Profit_Dashboard.pbix`.
3. If prompted, configure the Oracle connection and provide authorized credentials.
4. Refresh the data when the Oracle database is available.

## 9. Files and Evidence
- Dashboard: `Small_Business_Sales_Profit_Dashboard.pbix`
- Screenshot: `screenshots/powerbi_dashboard.png`

## 10. Limitations
The dashboard uses Import mode. Data may not reflect the latest database changes until it is refreshed.

The Net Profit value is negative because total expenses exceed estimated gross profit in the imported dataset.

The dashboard is intended for business monitoring and complements the PL/SQL business logic implemented in Oracle.

# Dataset Card – Online Retail

## 1. Dataset Information
- Dataset name: Online Retail
- File name: Online Retail.xlsx
- Format: Microsoft Excel (.xlsx)
- Local file size: 23,715,344 bytes (approximately 22.62 MiB)
- Original publisher: UCI Machine Learning Repository
- Creator: Daqing Chen
- UCI Dataset ID: 352
- DOI: https://doi.org/10.24432/C5BW33

## 2. Source
Official source:
https://archive.ics.uci.edu/dataset/352/online+retail

## 3. License
Creative Commons Attribution 4.0 International (CC BY 4.0).

Attribution:
Chen, D. (2015). Online Retail [Dataset]. UCI Machine Learning Repository.
https://doi.org/10.24432/C5BW33

## 4. Dataset Description
The dataset contains historical transactions from a UK-based online retailer.
It covers the period from 1 December 2010 to 9 December 2011.

The original dataset contains 541,909 transaction records and eight variables:
- InvoiceNo
- StockCode
- Description
- Quantity
- InvoiceDate
- UnitPrice
- CustomerID
- Country

## 5. Purpose in This Project
The dataset was selected to support the design and development of a Small Business Sales and Profit Tracking System.

It provides transaction, product, customer, quantity, date, and price information useful for sales analysis and product tracking.

## 6. Data Preparation
The project uses the original Excel workbook as its raw source.

Data preparation and transformation were performed during the normalization and database implementation phases. The prepared database structure separates business information into relational tables such as PRODUCTS, SALES, SALE_DETAILS, CUSTOMERS, and EXPENSES.

Refer to the normalization documentation and data dictionary for the implemented database design.

## 7. Limitations
- The dataset contains historical records, not current market transactions.
- The original data represents one online retail business.
- The original dataset does not directly provide all business information required by this project, such as operating expenses and purchase costs.
- Additional project data and business rules may therefore be required for profit and expense analysis.

## 8. Local Storage
Raw dataset location:
Phase_2_Data_Sourcing_and_Normalization/data/raw/Online Retail.xlsx

Phase VII documentation location:
data/dataset_card.md

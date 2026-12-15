# Data Pipeline

This diagram summarizes the data and system workflow of the Small Business Sales and Profit Tracking System.

## Files

- `data_pipeline.mmd`: Editable Mermaid source.
- `data_pipeline.png`: Exported pipeline diagram.

## Workflow

1. The Online Retail dataset is obtained from the UCI Machine Learning Repository.
2. Raw Excel data is staged and cleaned.
3. Phase II documents the normalized source-data model.
4. Phase IV implements the operational Oracle database.
5. Phase V adds PL/SQL procedures, functions, packages, and analytics.
6. Phase VI adds triggers, auditing, and security controls.
7. Power BI presents business information from the operational database.

## Design Note

The Phase II normalized source-data model and Phase IV operational Oracle schema serve different purposes. They are related project stages, not identical database schemas.

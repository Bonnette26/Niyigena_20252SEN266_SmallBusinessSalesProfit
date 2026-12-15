# Database Setup Scripts

Project: Small Business Sales and Profit Tracking System
Student: NIYIGENA Bonnette
Student ID: 20252SEN266
Group: I
Database: Oracle Database 26ai Free

## Scripts Execution Order

Run the scripts in the following order:

1. `01_create_pdb.sql` – Creates and opens the project Pluggable Database.
2. `02_create_user.sql` – Configures the project administrator and verifies privileges.
3. `03_tablespaces.sql` – Creates data, index, and temporary tablespaces.
4. `04_archive_log.sql` – Checks the database archive log mode.
5. `05_verify.sql` – Verifies the PDB, administrator, tablespaces, and privileges.

## Requirements

- Oracle Database 26ai Free.
- SQL*Plus.
- Appropriate SYSDBA privileges for PDB creation and database-level operations.

## Important Notes

- Run the PDB creation script from the CDB root using an authorized SYSDBA connection.
- The first script prompts for the administrator password using a hidden SQL*Plus input.
- Review and adjust the Oracle data-file paths in the PDB creation script if your installation uses different directories.
- The archive log script checks the current mode. It does not automatically enable ARCHIVELOG mode.
- Never commit database passwords or other credentials to GitHub.

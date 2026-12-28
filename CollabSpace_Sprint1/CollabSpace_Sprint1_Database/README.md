# CollabSpace – Sprint 1 (Database)

This repository folder contains the SQL Server database scripts and data schema documentation for CollabSpace Sprint 1.

## Project contents

- `sql/` – database creation, table creation, sample data, index, tests, and verification queries.
- `docs/DATA_SCHEMA.md` – entities, attributes, relationships, column definitions, constraints, and execution order.
- `docs/er_diagram/` – location for the ER diagram screenshot.
- `sql/CollabSpace_Sprint1_Complete_Original.sql` – original combined SQL script supplied for reference.

## Database details

- Database name: `CollabSpaceDB`
- Database platform: Microsoft SQL Server
- Tables: `User`, `Document`, `Session`, `EditOperation`, `DocumentSnapshot`

## SQL execution order

Open SQL Server Management Studio and run the scripts in this order:

1. `00_create_database.sql`
2. `01_create_tables.sql`
3. `02_insert_sample_data.sql`
4. `03_create_indexes.sql`
5. `04_verify_schema.sql`
6. `05_test_constraints.sql`
7. `06_relationship_queries.sql`
8. `07_final_verification.sql`

Run each script once, in order, against a fresh database. The setup script creates `CollabSpaceDB` only if it does not already exist. The table and sample-data scripts are not rerunnable on an already populated database because the tables/data already exist.

## Expected sample record counts

| Table | Rows |
|---|---:|
| User | 10 |
| Document | 10 |
| Session | 10 |
| EditOperation | 200 |
| DocumentSnapshot | 10 |

## ER diagram screenshot

The ER diagram screenshot is included at:

`docs/er_diagram/CollabSpace_ER_Diagram.webp`

## Add this folder to your existing GitHub repository

This package is a normal folder; a Git repository has not been initialized inside it. Copy the folder into your existing repository, then run the following commands from that repository root:

```bash
git add CollabSpace_Sprint1_Database
git commit -m "Add CollabSpace Sprint 1 database schema"
git push
```

If this folder itself is already the Git repository root, use:

```bash
git add .
git commit -m "Add CollabSpace Sprint 1 database schema"
git push
```

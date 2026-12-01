# 🏭 Qazaq Manufacturing

## CASE 23 — Manufacturing Management System

Өндірістік кәсіпорынды басқаруға арналған PostgreSQL деректер базасы.

**Орындаған:** Рахим Алихан  
**Тексерген:** Зупар.А 
**Жылы:** 2026

## Technologies

- PostgreSQL 17
- pgAdmin 4
- SQL
- Visual Studio Code
- GitHub

## Project Features

- 17 database tables
- 13 additional indexes
- 50 SQL queries
- Production management
- Inventory management
- Quality control
- Business analytics
- ERD diagram

## Project Structure

```
manufacturing-management-system/
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_constraints.sql
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_filtering.sql
│   ├── 03_aggregation.sql
│   ├── 04_joins.sql
│   ├── 05_case_update_delete.sql
│   └── 06_business_analysis.sql
├── docs/
│   ├── project_brief.md
│   ├── database_documentation.md
│   └── erd.png
├── results/
│   ├── analysis_summary.md
│   └── query_results/
│       └── business_summary.csv
├── presentation/
└── README.md
```

## Business Results

| Indicator | Result |
|---|---:|
| Products | 100 |
| Materials | 100 |
| Employees | 150 |
| Production orders | 500 |
| Completed orders | 400 |
| Total production | 135 000 |
| Good products | 133 350 |
| Defective products | 1 650 |
| Defect rate | 1.22% |
| Quality rate | 98.78% |

## ERD Diagram

![Database ERD](docs/erd.png)

## Installation

1. Install PostgreSQL and pgAdmin.
2. Create the manufacturing_management database.
3. Execute database/01_create_tables.sql.
4. Execute database/02_insert_data.sql.
5. Execute database/03_constraints.sql.
6. Run SQL queries from the queries folder.

## Conclusion

The project demonstrates relational database design, SQL programming, production management and business analytics using synthetic educational data.

© 2026 Rakhim Alikhan
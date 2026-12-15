# MediCore: A National Healthcare and Hospital Management System

**Course:** Database Management Systems, Fall 2026
**University:** Bahria University, Islamabad Campus, Department of Computer Science
**Author:** Hamza Tawhidi (01-134241-057)

MediCore is a relational database that stores hospital data in one central, consistent place: hospitals, departments, staff, patients, appointments, diagnoses, prescriptions, lab tests, wards, beds, and admissions. It is designed to **3NF** and includes queries, views, transactions, validation tests, and a dashboard.

## What is in this folder

| Path | Description |
| --- | --- |
| `MediCore_Final_Project_Report.pdf` | The full project report |
| `database/01_schema.sql` | Creates the database, 17 tables, constraints, trigger, and indexes |
| `database/02_data.sql` | Sample data (all fictional, 240 records) |
| `database/03_queries_views.sql` | 6 views and 14 queries |
| `database/04_transactions_tests.sql` | 5 transaction scenarios and 9 validation tests |
| `dashboard/dashboard.html` | The dashboard (open in any browser, no internet needed) |
| `diagrams/` | ER/EER diagram (PNG and SVG) |

## How to run

1. Install MySQL 8 or MariaDB 10.5+.
2. `mysql < database/01_schema.sql`
3. `mysql < database/02_data.sql`
4. `mysql medicore < database/03_queries_views.sql`
5. `mysql --force medicore < database/04_transactions_tests.sql`  (the tests are meant to raise errors; `--force` keeps the script running)
6. Open `dashboard/dashboard.html` in a browser.

## Links

- GitHub: [add link]
- LinkedIn video: [add link]

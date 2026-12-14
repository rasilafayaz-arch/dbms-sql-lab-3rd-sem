<div align="center">

# 🗄️ SQL Cheat Sheet Programs

**Every SQL command from the cheat sheet, turned into runnable, step-by-step programs.**

![SQL](https://img.shields.io/badge/language-SQL-0E8F5E?style=for-the-badge)
![Programs](https://img.shields.io/badge/programs-13-blue?style=for-the-badge)
![Commands](https://img.shields.io/badge/commands%20covered-60-success?style=for-the-badge)
![Level](https://img.shields.io/badge/level-beginner%20→%20intermediate-orange?style=for-the-badge)
![Databases](https://img.shields.io/badge/MySQL%20%7C%20PostgreSQL%20%7C%20Oracle-supported-informational?style=for-the-badge)

*Learn by running. One file per topic. Nothing left out.*

</div>

---

## 📖 Table of Contents

- [About](#-about)
- [What's Inside](#-whats-inside)
- [Repository Structure](#-repository-structure)
- [Quick Start](#-quick-start)
- [Program Index](#-program-index)
- [Complete Command Checklist](#-complete-command-checklist)
- [Database Compatibility](#-database-compatibility)
- [Sample Database](#-sample-database)
- [Suggested Learning Path](#-suggested-learning-path)
- [Safety Notes](#-safety-notes)
- [Troubleshooting](#-troubleshooting)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🎯 About

This repository takes a comprehensive SQL cheat sheet and converts **every command** into a **working program**. Instead of only reading syntax, you can run each file, see the result, and change it to experiment.

**Highlights**

- ✅ **60 commands** across **12 topic areas**, none skipped
- ✅ **Step-by-step** programs with comments explaining each step
- ✅ **One shared sample database**, so every example runs without edits
- ✅ **Dialect notes** wherever MySQL, PostgreSQL, Oracle or SQL Server differ
- ✅ Ordered numerically, so you can learn from top to bottom

---

## 📦 What's Inside

| Category | Commands covered |
|---|---|
| **DML** (Data Manipulation) | `SELECT` `INSERT` `UPDATE` `DELETE` |
| **DDL** (Data Definition) | `CREATE` `ALTER` `DROP` `TRUNCATE` |
| **DCL** (Data Control) | `GRANT` `REVOKE` |
| **Querying** | `SELECT` `WHERE` `ORDER BY` `GROUP BY` `HAVING` |
| **Joins** | `INNER` `LEFT` `RIGHT` `FULL` `CROSS` `SELF` `NATURAL` |
| **Subqueries** | `IN` `ANY` `ALL` |
| **Aggregates** | `COUNT` `SUM` `AVG` `MIN` `MAX` |
| **String functions** | `CONCAT` `SUBSTRING` `CHAR_LENGTH` `UPPER` `LOWER` `TRIM` `LEFT` `RIGHT` `REPLACE` |
| **Date & time** | `CURRENT_DATE` `CURRENT_TIME` `CURRENT_TIMESTAMP` `DATE_PART` `DATE_ADD` `DATE_SUB` `EXTRACT` `TO_CHAR` `TIMESTAMPDIFF` `DATEDIFF` |
| **Conditional** | `CASE` `IF` `COALESCE` `NULLIF` |
| **Set operations** | `UNION` `INTERSECT` `EXCEPT` |
| **Transactions** | `COMMIT` `ROLLBACK` `SAVEPOINT` `ROLLBACK TO SAVEPOINT` `SET TRANSACTION` |

---

## 🗂️ Repository Structure

```text
sql-cheat-sheet-programs/
├── README.md
├── 01_setup_sample_tables.sql
├── 02_dml_insert_select_update_delete.sql
├── 03_ddl_create_alter_truncate_drop.sql
├── 04_dcl_grant_revoke.sql
├── 05_querying_where_orderby_groupby_having.sql
├── 06_joins_inner_left_right_full_cross_self_natural.sql
├── 07_subqueries_in_any_all.sql
├── 08_aggregate_functions_count_sum_avg_min_max.sql
├── 09_string_functions.sql
├── 10_date_time_functions.sql
├── 11_conditional_case_if_coalesce_nullif.sql
├── 12_set_operations_union_intersect_except.sql
└── 13_transaction_control_commit_rollback_savepoint.sql
```

---

## 🚀 Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/<your-username>/sql-cheat-sheet-programs.git
cd sql-cheat-sheet-programs
```

### 2. Create a practice database

**MySQL**
```bash
mysql -u root -p -e "CREATE DATABASE sql_practice;"
```

**PostgreSQL**
```bash
createdb sql_practice
```

### 3. Run the setup file first

**MySQL**
```bash
mysql -u root -p sql_practice < 01_setup_sample_tables.sql
```

**PostgreSQL**
```bash
psql -d sql_practice -f 01_setup_sample_tables.sql
```

> 💡 PostgreSQL users: replace `AUTO_INCREMENT` in the setup file with `GENERATED ALWAYS AS IDENTITY` (or use `SERIAL`).

### 4. Run any program

```bash
mysql -u root -p sql_practice < 05_querying_where_orderby_groupby_having.sql
# or
psql -d sql_practice -f 05_querying_where_orderby_groupby_having.sql
```

Prefer a GUI? Open any file in **DBeaver**, **DbVisualizer**, **MySQL Workbench**, **pgAdmin** or **VS Code (SQL extensions)** and run it statement by statement.

---

## 📑 Program Index

| # | File | Topic | What you will practise |
|---|---|---|---|
| 01 | `01_setup_sample_tables.sql` | Setup | Creates and fills all sample tables. **Run first.** |
| 02 | `02_dml_insert_select_update_delete.sql` | DML | Adding, reading, changing and removing rows |
| 03 | `03_ddl_create_alter_truncate_drop.sql` | DDL | Building and changing table structure (uses `_demo` tables, so your data is safe) |
| 04 | `04_dcl_grant_revoke.sql` | DCL | Giving and taking away user privileges |
| 05 | `05_querying_where_orderby_groupby_having.sql` | Querying | Filtering, sorting and grouping results |
| 06 | `06_joins_inner_left_right_full_cross_self_natural.sql` | Joins | Combining tables in all 7 ways |
| 07 | `07_subqueries_in_any_all.sql` | Subqueries | Queries inside queries |
| 08 | `08_aggregate_functions_count_sum_avg_min_max.sql` | Aggregates | Totals, averages, extremes |
| 09 | `09_string_functions.sql` | Strings | Cleaning, cutting and combining text |
| 10 | `10_date_time_functions.sql` | Dates | Current time, date maths, formatting |
| 11 | `11_conditional_case_if_coalesce_nullif.sql` | Conditionals | If/else logic and NULL handling |
| 12 | `12_set_operations_union_intersect_except.sql` | Set operations | Merging and comparing result sets |
| 13 | `13_transaction_control_commit_rollback_savepoint.sql` | Transactions | All-or-nothing changes, savepoints, isolation levels |

---

## ✅ Complete Command Checklist

Tick these off as you practise.

- [ ] **DML:** `SELECT` · `INSERT` · `UPDATE` · `DELETE`
- [ ] **DDL:** `CREATE` · `ALTER` · `DROP` · `TRUNCATE`
- [ ] **DCL:** `GRANT` · `REVOKE`
- [ ] **Querying:** `SELECT` · `WHERE` · `ORDER BY` · `GROUP BY` · `HAVING`
- [ ] **Joins:** `INNER JOIN` · `LEFT JOIN` · `RIGHT JOIN` · `FULL JOIN` · `CROSS JOIN` · `SELF JOIN` · `NATURAL JOIN`
- [ ] **Subqueries:** `IN` · `ANY` · `ALL`
- [ ] **Aggregates:** `COUNT()` · `SUM()` · `AVG()` · `MIN()` · `MAX()`
- [ ] **Strings:** `CONCAT()` · `SUBSTRING()` · `CHAR_LENGTH()` · `UPPER()` · `LOWER()` · `TRIM()` · `LEFT()` · `RIGHT()` · `REPLACE()`
- [ ] **Dates:** `CURRENT_DATE()` · `CURRENT_TIME()` · `CURRENT_TIMESTAMP()` · `DATE_PART()` · `DATE_ADD()` / `DATE_SUB()` · `EXTRACT()` · `TO_CHAR()` · `TIMESTAMPDIFF()` · `DATEDIFF()`
- [ ] **Conditional:** `CASE` · `IF()` · `COALESCE()` · `NULLIF()`
- [ ] **Set operations:** `UNION` · `INTERSECT` · `EXCEPT`
- [ ] **Transactions:** `COMMIT` · `ROLLBACK` · `SAVEPOINT` · `ROLLBACK TO SAVEPOINT` · `SET TRANSACTION`

---

## 🔌 Database Compatibility

SQL is a standard, but every database adds its own flavour. Here is where the programs differ.

| Feature | MySQL | PostgreSQL | Oracle | SQL Server |
|---|:---:|:---:|:---:|:---:|
| `FULL JOIN` | ❌ use `LEFT` + `UNION` + `RIGHT` | ✅ | ✅ | ✅ |
| `NATURAL JOIN` | ✅ | ✅ | ✅ | ❌ |
| `INTERSECT` / `EXCEPT` | ✅ (8.0.31+) | ✅ | `MINUS` for except | ✅ |
| `IF()` function | ✅ | ❌ use `CASE` | ❌ use `CASE` | `IIF()` |
| `DATE_ADD` / `DATE_SUB` | ✅ | ❌ use `+ INTERVAL` | ❌ | `DATEADD()` |
| `TIMESTAMPDIFF` / `DATEDIFF` | ✅ | ❌ use date subtraction | ❌ | `DATEDIFF()` |
| `DATE_PART` | ❌ | ✅ | ❌ | ❌ |
| `TO_CHAR` | ❌ | ✅ | ✅ | ❌ |
| `EXTRACT` | ✅ | ✅ | ✅ | ❌ use `DATEPART()` |
| `LEFT()` / `RIGHT()` | ✅ | ✅ | ❌ use `SUBSTR()` | ✅ |
| `CHAR_LENGTH` | ✅ | ✅ | `LENGTH()` | `LEN()` |
| Start a transaction | `START TRANSACTION` | `BEGIN` | implicit | `BEGIN TRANSACTION` |

> The program files include comments marking which statements belong to which database. Run only the ones your database supports.

---

## 🧪 Sample Database

`01_setup_sample_tables.sql` creates a small, shared database used by all programs.

| Table | Purpose | Key columns |
|---|---|---|
| `departments` | Company departments | `id`, `department_name`, `employee_id` |
| `employees` | Staff records | `employee_id`, `first_name`, `last_name`, `age`, `department_id` |
| `customers` | Customer records | `customer_id`, `first_name`, `last_name`, `age`, `city` |
| `products` | Product catalogue | `product_id`, `product_name`, `category`, `price` |
| `orders` | Customer orders | `order_id`, `order_number`, `total_amount`, `discounted_amount` |
| `previous_orders` | Historical order totals | `total_amount` |
| `suppliers` | Supplier locations | `supplier_id`, `city` |
| `supplier_products` | Supplier prices | `unit_price` |
| `sales` | Revenue figures | `revenue` |
| `product_descriptions` | Product text | `description` |

---

## 🧭 Suggested Learning Path

| Stage | Files | Goal |
|---|---|---|
| 🌱 **Beginner** | `01` → `02` → `03` → `05` | Create tables, add data, write your first queries |
| 🌿 **Core skills** | `08` → `09` → `11` | Summarise data, clean text, add logic |
| 🌳 **Intermediate** | `06` → `07` → `12` | Combine tables, nest queries, merge result sets |
| 🚀 **Advanced** | `10` → `13` → `04` | Work with dates, protect data with transactions, manage access |

---

## ⚠️ Safety Notes

- 🧨 `DROP` and `TRUNCATE` permanently remove data. File `03` uses separate `_demo` tables, but **never run these on a production database**.
- 🔐 File `04` creates database users and changes privileges. Run it **only as an admin on a practice database**, and change the sample passwords.
- 🛟 `UPDATE` and `DELETE` without `WHERE` affect **every row**. The programs always include `WHERE`; keep that habit.
- 🔁 Use `BEGIN` + `ROLLBACK` (file `13`) to test risky changes safely.

---

## 🛠️ Troubleshooting

| Problem | Likely cause | Fix |
|---|---|---|
| `Table doesn't exist` | Setup not run | Run `01_setup_sample_tables.sql` first |
| `Syntax error near AUTO_INCREMENT` | Using PostgreSQL | Use `SERIAL` or `GENERATED ALWAYS AS IDENTITY` |
| `Function does not exist` | Command belongs to another database | Check the [compatibility table](#-database-compatibility) |
| `FULL JOIN` fails in MySQL | Not supported | Use the `LEFT JOIN … UNION … RIGHT JOIN` version in file `06` |
| `Duplicate entry` on re-run | Data already inserted | Drop and recreate the practice database, then re-run setup |
| `Permission denied` in file `04` | Not an admin user | Run as `root` (MySQL) or `postgres` (PostgreSQL) |

---

## 🤝 Contributing

Contributions are welcome!

1. **Fork** the repository
2. Create a branch: `git checkout -b feature/add-window-functions`
3. Add or improve a program, keeping the numbered `NN_topic_name.sql` file naming
4. Commit: `git commit -m "Add window functions program"`
5. Push and open a **Pull Request**

**Ideas for extensions:** window functions (`ROW_NUMBER`, `RANK`), CTEs (`WITH`), indexes, views, stored procedures, triggers.

---

## 📜 License

Released under the **MIT License**, free to use, copy, modify and share for learning and teaching. Add a `LICENSE` file to the repository root to make this official.

---

<div align="center">

**⭐ If this helped you learn SQL, give the repository a star! ⭐**

Happy querying! 🚀

</div>

# MySQL Practice

A hands-on collection of MySQL queries and exercises covering database fundamentals, relational table operations, data manipulation, joins, aggregate functions, and window functions.

## Repository structure

| File | What it covers |
|---|---|
| [Database_Basics.sql](Database_Basics.sql) | Creating databases and tables, inserting, updating and deleting records, altering table structures, keys, and joins |
| [Advanced_Queries.sql](Advanced_Queries.sql) | Grouping, filtering, distinct values, CASE expressions, sorting, aggregate functions, and window functions |

## Topics covered

### Database fundamentals — `Database_Basics.sql`

- Creating and selecting databases with `CREATE DATABASE` and `USE`
- Creating tables and defining columns and data types
- Inserting records with `INSERT INTO`
- Retrieving records with `SELECT`
- Updating and deleting records with `UPDATE` and `DELETE`
- Modifying table structures with `ALTER TABLE`
- Adding, renaming, and dropping columns
- Primary keys, foreign keys, and `AUTO_INCREMENT`
- Inspecting tables with `DESC` and `SHOW TABLES`
- Joining related tables with `JOIN`

### Advanced SQL — `Advanced_Queries.sql`

- Modifying column data types
- Inserting multiple rows in one statement
- Counting and grouping records with `COUNT()` and `GROUP BY`
- Filtering grouped results with `HAVING`
- Selecting unique values with `DISTINCT`
- Conditional results with `CASE`
- Sorting and limiting results with `ORDER BY` and `LIMIT`
- Aggregate functions: `SUM()`, `AVG()`, `MIN()`, and `MAX()`
- Window functions: `ROW_NUMBER()` and `RANK()`
- Department-wise ranking with `PARTITION BY`

## Getting started

Clone the repository:

```bash
git clone https://github.com/akhilesh-g18/MYSQL-PRACTICE.git
```

Open the SQL files in MySQL Workbench or another MySQL-compatible SQL editor. Run the statements in sequence and make sure the required databases and tables exist before executing dependent queries.

## Purpose

This repository tracks my ongoing MySQL learning through practical SQL exercises. More queries and concepts will be added as I continue learning.

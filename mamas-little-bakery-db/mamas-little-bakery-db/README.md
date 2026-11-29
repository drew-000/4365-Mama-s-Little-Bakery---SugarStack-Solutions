# Mama's Little Bakery — Relational Database

A MySQL 8 database for a small multi-store bakery, designed and built as a team project for **CIS 4365 Database Management** at the University of Houston (Fall 2026). It covers products and recipes, ingredients and suppliers, inventory and waste, customers and loyalty, orders and payments, staffing and shifts, promotions, catering, and reporting.

- **39 tables**, normalized to **3NF**
- **52 foreign keys**, plus UNIQUE and CHECK constraints
- **894 rows** of sample data (all names, emails and phone numbers are fictional)
- Hosted on **AWS RDS (MySQL 8.4)** during the project; runs on any local MySQL 8 server

## Entity-relationship diagram

![ERD](erd/erd.png)

Color key: blue = ordinary entity, red = associative entity (resolves a many-to-many), yellow = entity created during normalization.

## My part

I was the group leader. I designed and built six entities and the two business questions below, and reviewed and scored each teammate's ERD and SQL work.

| Entity | Role in the design |
| --- | --- |
| `PROMOTION` | Time-limited campaign that applies one discount |
| `DISCOUNT` | Reusable discount rule (percentage or fixed amount) |
| `PRODUCT_PROMOTION` | Resolves the many-to-many between products and promotions |
| `EVENT` | An occasion the bakery caters (wedding, corporate, etc.) |
| `CATERING` | A customer's catering order for one event |
| `INVOICE` | A bill to a catering customer **or** from a supplier, never both (enforced with a CHECK constraint) |

### Requirement 6: Promotion Effectiveness

Did promotions increase sales? For each promoted product, the query compares units sold before the promotion with units sold during it, and returns the growth rate.

- Joins `PROMOTION → PRODUCT_PROMOTION → PRODUCT → ORDER_LINE → CUSTOMER_ORDER`
- Uses `SUM(CASE …)` to split sales into *before* and *during* in one pass
- Uses `NULLIF` so products with no earlier sales return `NULL` instead of dividing by zero

[`queries/06_promotion_effectiveness.sql`](queries/06_promotion_effectiveness.sql)

Example result: the Christmas Dessert Sale took Chocolate Chip Cookies from 25 to 32 units sold (+28%).

![Requirement 6 result](screenshots/06_promotion_effectiveness_1.png)

### Requirement 7: Catering Revenue

How much catering revenue does each event type bring in?

- Joins `EVENT → CATERING → INVOICE`
- Supplier invoices have no `CATERING_ID`, so the join leaves them out automatically

[`queries/07_catering_revenue.sql`](queries/07_catering_revenue.sql)

Result: weddings lead with $3,450 from 2 orders, out of $10,080 in total catering revenue.

![Requirement 7 result](screenshots/07_catering_revenue.png)

## Run it locally

Requires MySQL 8.0 or newer.

```sql
CREATE DATABASE mamas_little_bakery;
USE mamas_little_bakery;
SOURCE database/mamas_little_bakery.sql;
SOURCE database/constraints_promotion_catering.sql;   -- optional: NOT NULL and CHECK rules for my tables
SOURCE queries/06_promotion_effectiveness.sql;
SOURCE queries/07_catering_revenue.sql;
```

In MySQL Workbench you can instead use **Server → Data Import** on `database/mamas_little_bakery.sql`, then open and run the query files.

## Skills shown

Relational modeling (ERD, cardinality and optionality), normalization to 3NF, resolving many-to-many relationships, MySQL DDL with primary, foreign, unique and check constraints, multi-table joins, conditional aggregation, NULL-safe calculations, and cloud database hosting on AWS RDS.

## Credits

Team project by Group 3 (SugarStack Solutions), CIS 4365, University of Houston. Each member designed their own set of entities and queries; this repository highlights my portion alongside the full shared schema.

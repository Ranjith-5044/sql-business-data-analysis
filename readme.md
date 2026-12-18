# Business Data Analysis Using SQL

**Codomax Digital Solutions Internship — Week 3 (Module 03)**

An intermediate SQL project analyzing a relational retail business database (`retail_business_db`) to uncover sales trends, customer value, product performance, and retention opportunities using **MySQL**.

## Tools Used
- **MySQL** (compatible with MySQL Workbench or VS Code SQL extensions)
- **SQL** (`CREATE TABLE`, `INSERT`, `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, `HAVING`, aggregate functions, `INNER JOIN`, `LEFT JOIN`)
- **VS Code**

## Project Structure
```text
sql-business-data-analysis/
├── 01_schema_and_data.sql
├── 02_analysis_queries.sql
└── README.md
```

## Database Schema
- **`customers`** — 12 customers (`customer_id`, `customer_name`, `city`, `segment`, `signup_date`)
- **`products`** — 10 products across 3 categories (`product_id`, `product_name`, `category`, `unit_price`)
- **`orders`** — 30 orders spanning Jan–Jun 2026 (`order_id`, `customer_id`, `product_id`, `order_date`, `quantity`, `status`)

## Key Business Insights (Jan–Jun 2026)
- **Overall KPIs:** 30 total orders, with **27 Completed (90.0%)**, 2 Cancelled (6.7%), and 1 Returned (3.3%).
- **Completed Revenue:** **$5,855.00** total, with an average completed order value of **$216.85**.
- **Peak Month:** **June 2026** generated the highest revenue (**$1,208.00** across 7 completed orders); April 2026 was the lowest (**$610.00**).
- **Top Category by Revenue:** **Furniture** led with **$3,025.00** (9 orders), followed closely by **Electronics** at **$2,645.00** (14 orders) and **Stationery** at **$185.00** (4 orders).
- **Top Product:** **27-inch Monitor** (**$1,820.00**, 7 units sold), followed by **Ergonomic Office Chair** (**$1,520.00**, 8 units sold) and **Standing Desk** (**$1,400.00**, 4 units sold).
- **Top Customers:** Corporate buyers dominated the top four spots — **Priya Nair** ($1,405.00), **Divya Reddy** ($1,250.00), **Karthik Raj** ($990.00), and **Meera Krishnan** ($715.00).
- **Retention Opportunity (`LEFT JOIN`):** **Kavya Rao** (Bengaluru, Home Office) signed up in September 2025 but has **0 completed orders**, making her a clear target for a re-engagement campaign.

## Queries Included (`02_analysis_queries.sql`)
1. High-value completed orders (`SELECT`, `WHERE`, `ORDER BY`, `INNER JOIN`)
2. Overall business KPIs (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`)
3. Order status breakdown (`GROUP BY`, percentage share)
4. Monthly sales trend (`DATE_FORMAT`, `GROUP BY`)
5. Revenue & units sold by product category
6. Top 5 customers by total spend
7. Revenue breakdown by city and customer segment
8. Customers with zero completed orders (`LEFT JOIN`, `HAVING`)
9. Best-selling products by revenue

## How to Run
1. Open **MySQL Workbench** (or VS Code with a MySQL extension connected to your local server).
2. Execute `01_schema_and_data.sql` to create `retail_business_db`, its tables, and sample data.
3. Execute `02_analysis_queries.sql` to run all 9 analysis queries and review the business insights.
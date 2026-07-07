# Project 3 — SQL Data Analysis
**DecodeLabs Industrial Training Kit | Batch 2026**

## Overview
This project applies core SQL skills — `SELECT`, `WHERE`, `GROUP BY`,
`ORDER BY`, `HAVING`, and aggregate functions (`COUNT`, `SUM`, `AVG`) —
to a 1,200-row e-commerce order dataset, in order to extract business
insights around sales, fulfillment, and customer behavior.

## Repository Structure
```
├── data/
│   └── Dataset_for_Data_Analytics.xlsx   # source dataset (1,200 rows, 14 columns)
├── sql/
│   └── project3_queries.sql              # all 12 queries, annotated
├── output/
│   └── Q1..Q12_*.csv                     # result of each query
├── docs/
│   ├── SQL_Data_Analysis_Project3_Report.docx
│   └── SQL_Data_Analysis_Project3_Report.pdf   # full write-up with insights
├── run_analysis.py                       # loads data + runs all queries
├── requirements.txt
└── README.md
```

## Dataset
`Orders` table — one row per order:

| Column | Description |
|---|---|
| OrderID | Unique order identifier |
| Date | Order date |
| CustomerID | Customer identifier |
| Product | One of 7 product categories |
| Quantity | Units ordered |
| UnitPrice | Price per unit |
| ShippingAddress | Delivery address |
| PaymentMethod | One of 5 payment methods |
| OrderStatus | Shipped / Delivered / Cancelled / Returned / Pending |
| TrackingNumber | Shipment tracking ID |
| ItemsInCart | Items in cart at checkout |
| CouponCode | Coupon applied (nullable) |
| ReferralSource | Marketing channel that drove the order |
| TotalPrice | Final order value |

No missing values except `CouponCode` (309 orders had no coupon applied).

## How to Run
```bash
pip install -r requirements.txt
python run_analysis.py
```
This loads the dataset into a local SQLite database (`data/orders.db`),
runs every query in `sql/project3_queries.sql`, and writes results to `output/`.

## Queries Covered
1. Basic `SELECT` — raw record preview
2. `WHERE` filtering — delivered orders over $2,000
3. `GROUP BY` + `COUNT` — order volume by product
4. `GROUP BY` + `SUM`/`AVG` — revenue and average order value by product
5. `GROUP BY` — revenue by payment method
6. Scalar subquery — % of total orders by status
7. `HAVING` — products with revenue over $150,000
8. `GROUP BY` — referral source performance
9. `GROUP BY` + `COALESCE` — coupon usage
10. Top 10 customers by total spend
11. Date functions — monthly sales trend
12. Multi-column `GROUP BY` — cancelled/returned orders by payment method

## Key Findings
- **Fulfillment risk:** Cancelled (20.8%) and Returned (20.6%) orders
  together make up over 41% of all orders — only 19.25% reach "Delivered."
- **Product performance:** Chair ($195,620) and Printer ($195,613) are
  the top revenue drivers; Phone ($151,722) is the weakest, though every
  product clears $150K.
- **Marketing:** Instagram is the strongest referral channel by both
  order count (259) and revenue ($275,285).
- **Customers:** Top spenders are almost entirely one-time buyers, not
  repeat customers — high spend comes from large single orders.
- **Payment methods:** Revenue is evenly distributed across all 5
  payment methods (no single method dominates or is safer).

Full write-up with all query outputs and insights: see
[`docs/SQL_Data_Analysis_Project3_Report.pdf`](docs/SQL_Data_Analysis_Project3_Report.pdf).

## Tools Used
- SQL (SQLite dialect)
- Python (pandas, sqlite3)

## Author
Data Analytics Intern — DecodeLabs, Batch 2026

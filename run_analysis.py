"""
Project 3: SQL Data Analysis
Loads Dataset_for_Data_Analytics.xlsx into a local SQLite database,
runs every query in sql/project3_queries.sql, and writes each
result set to output/<query_name>.csv.

Usage:
    pip install pandas openpyxl
    python run_analysis.py
"""

import re
import sqlite3
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).parent
DATA_FILE = ROOT / "data" / "Dataset_for_Data_Analytics.xlsx"
SQL_FILE = ROOT / "sql" / "project3_queries.sql"
DB_FILE = ROOT / "data" / "orders.db"
OUTPUT_DIR = ROOT / "output"

QUERY_NAMES = [
    "Q1_basic_select",
    "Q2_where_filter",
    "Q3_group_count",
    "Q4_group_sum_avg",
    "Q5_payment_method_breakdown",
    "Q6_order_status_distribution",
    "Q7_having_high_value_products",
    "Q8_referral_source_performance",
    "Q9_coupon_usage",
    "Q10_top_customers",
    "Q11_monthly_sales_trend",
    "Q12_cancelled_returned_by_payment",
]


def load_data_to_sqlite():
    df = pd.read_excel(DATA_FILE)
    conn = sqlite3.connect(DB_FILE)
    df.to_sql("Orders", conn, if_exists="replace", index=False)
    return conn


def split_queries(sql_text):
    # Strip full-line comments, then split on semicolons
    lines = [ln for ln in sql_text.splitlines() if not ln.strip().startswith("--")]
    cleaned = "\n".join(lines)
    statements = [s.strip() for s in cleaned.split(";") if s.strip()]
    return statements


def main():
    OUTPUT_DIR.mkdir(exist_ok=True)
    conn = load_data_to_sqlite()

    sql_text = SQL_FILE.read_text()
    statements = split_queries(sql_text)

    if len(statements) != len(QUERY_NAMES):
        print(f"Warning: found {len(statements)} statements, "
              f"expected {len(QUERY_NAMES)}. Check sql file formatting.")

    for name, stmt in zip(QUERY_NAMES, statements):
        result = pd.read_sql_query(stmt, conn)
        out_path = OUTPUT_DIR / f"{name}.csv"
        result.to_csv(out_path, index=False)
        print(f"[OK] {name}: {len(result)} rows -> {out_path.relative_to(ROOT)}")

    conn.close()
    print("\nDone. All results written to /output.")


if __name__ == "__main__":
    main()

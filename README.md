# Cafe Sales Analytics: From Raw Data to Interactive Dashboard

An end-to-end data analysis project covering data cleaning, SQL-based KPI analysis, and an interactive Power BI dashboard for a cafe sales dataset.

## 📋 Project Workflow

```
Raw Data (Dirty CSV) → Python Cleaning → SQL Server (KPI Analysis) → Power BI Dashboard
```

## 🛠️ Tech Stack

- **Python** (Pandas, NumPy) — data cleaning & preprocessing
- **SQL Server** (T-SQL) — KPI analysis using Window Functions & CTEs
- **Power BI** (Power Query, DAX, Data Modeling) — interactive dashboard

---

## 1. Data Cleaning (Python)

The raw dataset (`dirty_cafe_sales.csv`) contained missing values, placeholder strings (`"UNKNOWN"`, `"ERROR"`), and inconsistent data types across columns: `Item`, `Quantity`, `Price Per Unit`, `Total Spent`, `Payment Method`, `Location`, `Transaction Date`.

Cleaning steps:

- Replaced `"UNKNOWN"` / `"ERROR"` placeholders with `NaN`
- Cast columns to correct types (numeric → float, categorical → string, dates → datetime)
- Built a `price_map` (average `Price Per Unit` per `Item`) to impute missing prices
- Imputed missing `Price Per Unit` via `price_map`, falling back to `Total Spent / Quantity`
- Imputed missing `Quantity` via `Total Spent / Price Per Unit`
- Imputed missing `Total Spent` via `Quantity * Price Per Unit`
- Imputed missing `Item` via reverse price-to-item lookup (only for unambiguous prices), otherwise labeled `"Unknown"`
- Imputed missing `Location` as `"In-store"` when `Payment Method == "Cash"`
- Filled remaining missing `Payment Method` / `Location` with `"Unknown"`
- Dropped only rows where `Total Spent`, `Quantity`, or `Price Per Unit` could not be recovered
- Parsed `Transaction Date` with `errors='coerce'` and added a `has_valid_date` flag
- Extracted `Year` and `month` columns for time-based analysis
- Validated results with assertions (`Quantity > 0`, valid `Payment Method` categories)

**Output:** `new_cleaned_cafe_sales.csv`

---

## 2. SQL Analysis (10 KPI Questions)

Implemented in SQL Server using aggregate functions, **CTEs**, and **Window Functions** (`RANK() OVER`, `LAG() OVER`, `SUM() OVER`):

1. Total revenue, total transactions, and average order value (AOV)
2. Monthly revenue trend
3. Highest and lowest revenue months
4. Top products by total revenue
5. Top products by quantity sold
6. Revenue contribution % per product (Pareto analysis)
7. Performance by payment method (transactions, revenue, AOV)
8. In-store vs. Takeaway performance comparison
9. Top 3 best-performing products per month (using `RANK() OVER (PARTITION BY ...)`)
10. Month-over-month (MoM) revenue growth rate (using `LAG()`)

---

## 3. Power BI Dashboard

Built on a proper **star-schema-style data model** (rather than importing each query as a flat table) for full cross-filtering across visuals.

### Data Model
- Custom **Date table** with a calculated calendar range, connected via a One-to-Many relationship to the fact table
- Sort-by-column configuration for correct chronological ordering of months

### Key DAX Measures
```dax
Total Revenue       = SUM(cafe_sales[Total Spent])
Total Transactions  = COUNTROWS(cafe_sales)
Average Order Value = DIVIDE([Total Revenue], [Total Transactions])
MoM Growth %        = DIVIDE([Total Revenue] - [Revenue PM], [Revenue PM])
Item Contribution % = DIVIDE([Total Revenue], CALCULATE([Total Revenue], ALL(cafe_sales[Item])))
```
Plus time-intelligence (`DATEADD`), and ranking (`RANKX`, `TOPN`) for Pareto and top-N-per-month analysis.

### Dashboard Pages
| Page | Contents |
|---|---|
| **Overview** | KPI cards (Revenue, Transactions, AOV), monthly revenue trend, highest/lowest month |
| **Product Performance** | Top products by revenue & quantity, Pareto chart (bars + cumulative % line) |
| **Payment & Location** | Revenue share and AOV by payment method and by location |
| **Monthly Deep Dive** | Top 3 products per month, month-over-month growth chart |

---



---

## 📊 Key Insights
<img width="1120" height="635" alt="Overview" src="https://github.com/user-attachments/assets/d17bf623-9993-461e-8de6-1caf031743bf" />
<img width="1139" height="645" alt="Payment location" src="https://github.com/user-attachments/assets/cb9d1b81-9a82-40f1-8ccd-ba6e4e0f7abf" />
<img width="1139" height="643" alt="Product Performance" src="https://github.com/user-attachments/assets/d82d1b15-389c-4aa3-aaa6-71064aed38de" />
<img width="1140" height="645" alt="Monthely deep dive" src="https://github.com/user-attachments/assets/d2580f34-bed7-44ff-b224-f329d699bd4f" />



---

## 🚀 How to Reproduce

1. Run `python/data_cleaning.py` on the raw dataset to generate the cleaned CSV
2. Load the cleaned CSV into SQL Server and run `sql/kpi_analysis.sql`
3. Open `powerbi/cafe_sales_dashboard.pbix` in Power BI Desktop and point the data source to your SQL Server instance

---

## 👤 Author

Mostafa Omran 

linked in : https://www.linkedin.com/in/mostafa-omran-bb9504296/

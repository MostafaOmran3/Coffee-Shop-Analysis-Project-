# Coffee-Shop-Analysis-Project-
Retail sales data cleaning and quality validation project using Python and PostgreSQL. Applied business-rule checks, handled missing values, enforced schema, and ensured data consistency. Performed SQL-based KPI and trend analysis. Next step: build an interactive Power BI dashboard for revenue, product, time, and payment insights.


# Retail Sales Data Cleaning & Business Analytics

## 📌 Project Overview
This project focuses on transforming raw retail transaction data into a clean, reliable, and analysis-ready dataset using professional Data Quality practices. The cleaned dataset was loaded into PostgreSQL for business analysis using SQL.

The project covers the full data lifecycle:
- Data Cleaning
- Data Quality Validation
- Schema Enforcement
- Database Modeling
- Business Analysis

---

## 🎯 Objectives
- Improve data accuracy and completeness
- Apply business-rule validation
- Handle missing and inconsistent data safely
- Enforce correct data types
- Load clean data into PostgreSQL
- Perform SQL-based business analysis

---

## 🧹 Data Cleaning & Quality Checks

The following data quality dimensions were implemented:

### 1️⃣ Accuracy
- Validated business rule: `Total Spent = Quantity × Price Per Unit`
- Recalculated missing unit prices
- Avoided ambiguous inference
- Applied deterministic mapping only

### 2️⃣ Completeness
- Measured NULL percentages
- Filled non-critical categorical fields with `Unknown`
- Preserved missing datetime values using flags

### 3️⃣ Consistency
- Standardized categorical values
- Applied high-confidence inference (Cash ⇒ In-store)

### 4️⃣ Validity
- Enforced correct data types
- Applied enum validation for payment methods
- Converted datetime columns properly

### 5️⃣ Uniqueness
- Verified transaction ID uniqueness
- Checked duplicate records

---

## 🗄 Database Implementation
The cleaned dataset was loaded into PostgreSQL with appropriate schema mapping:

- VARCHAR / TEXT for categorical fields
- NUMERIC(10,2) for financial fields
- TIMESTAMP for transaction date
- BOOLEAN for data quality flags

---

## 📊 Business Analysis (SQL)

Key business questions answered:
- Total revenue and average order value
- Revenue trends over time
- Top-performing products
- Product contribution percentage
- Payment method performance
- Location performance comparison
- Data quality impact analysis

Advanced SQL techniques used:
- GROUP BY aggregations
- Window functions
- Ranking (Top-N analysis)
- Contribution percentage calculation

---

## 🧠 Key Learnings
- Data quality decisions must be business-driven
- Not all missing values should be imputed
- Deterministic inference is critical to avoid data fabrication
- SQL is the foundation of business analytics
- Proper schema design improves analytical performance

---

## 🛠 Tech Stack
- Python (Pandas)
- PostgreSQL
- SQL
- Data Quality Framework

---

## 🚀 Next Steps
- Power BI Dashboard implementation
- Star schema modeling
- KPI automation
- Data pipeline orchestration


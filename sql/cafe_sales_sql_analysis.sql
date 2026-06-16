

select * from cafe_sales;

#1- What is the total revenue, total number of transactions, and average order value (AOV)?

select count(*) as total_transactions ,
 sum("Total Spent") as total_revenue ,
 avg("Total Spent") as avg_ord_value 
 from cafe_sales;

#2-How does revenue change over time (monthly trend)?

SELECT 
    "Year",
    month,
    SUM("Total Spent") AS revenue
FROM cafe_sales
WHERE has_valid_date = TRUE
GROUP BY "Year" , month
ORDER BY "Year" , month;

#3-Which month recorded the highest and lowest revenue?


SELECT 
    "Year",
    month,
    SUM("Total Spent") AS revenue
FROM cafe_sales
WHERE has_valid_date = TRUE
GROUP BY "Year" , month
ORDER BY revenue DESC;

#4-Which products generate the highest total revenue?

SELECT 
    "Item",
    SUM("Total Spent") AS revenue
FROM cafe_sales
WHERE "Item" <> 'Unknown'
GROUP BY "Item"
ORDER BY revenue DESC;

#5-Which products sell the highest quantity?


SELECT 
    "Item",
    SUM("Quantity") AS total_quantity
FROM cafe_sales
WHERE "Item" <> 'Unknown'
GROUP BY "Item"
ORDER BY total_quantity DESC;

#6- What is the revenue contribution percentage of each product? (Pareto analysis)

SELECT 
    "Item",
    SUM("Total Spent") AS revenue,
    SUM("Total Spent") * 100.0 /
        SUM(SUM("Total Spent")) OVER () AS contribution_pct
FROM cafe_sales
WHERE "Item" <> 'Unknown'
GROUP BY "Item"
ORDER BY contribution_pct DESC;

#7- How does performance vary by payment method (transactions, revenue, average order value)?

SELECT 
   "Payment Method" ,
    COUNT(*) AS transactions,
    SUM("Total Spent") AS revenue,
    AVG("Total Spent") AS avg_order
FROM cafe_sales
where "Payment Method" <> 'Unknown'
GROUP BY "Payment Method" 
ORDER BY revenue DESC;

#8-How does performance compare between In-store and Takeaway transactions?

SELECT 
   "Location" ,
    COUNT(*) AS transactions,
    SUM("Total Spent") AS revenue,
    AVG("Total Spent") AS avg_order
FROM cafe_sales
where "Location" <> 'Unknown'
GROUP BY "Location";

#9- What are the top 3 best-performing products each month?

SELECT *
FROM (
    SELECT 
       "Year" ,
        month,
        "Item",
        SUM("Total Spent") AS revenue,
        RANK() OVER (
            PARTITION BY "Year", month
            ORDER BY SUM("Total Spent") DESC
        ) AS rnk
    FROM cafe_sales
    WHERE has_valid_date = TRUE
    GROUP BY "Year", month, "Item"
) t
WHERE rnk <= 3;


#10- What is the month-over-month (MoM) revenue growth rate?


WITH monthly_sales AS (
    SELECT 
        "Year",
        month,
        SUM("Total Spent") AS revenue
    FROM cafe_sales
    WHERE has_valid_date = TRUE
    GROUP BY "Year", month
)

SELECT
   "Year",
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY "Year", month) AS prev_month_revenu,
	    ROUND(
        (revenue - LAG(revenue) OVER (ORDER BY "Year", month)) 
        * 100.0 
        / LAG(revenue) OVER (ORDER BY "Year", month),
        2
    ) AS mom_growth_pct
FROM monthly_sales
ORDER BY "Year", month;







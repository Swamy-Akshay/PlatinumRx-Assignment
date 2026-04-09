-- PlatinumRx Assignment
-- File: 04_Clinic_Queries.sql
-- Description: SQL queries for Clinic Management System (Part B)

-- =====================================================
-- Q1: Revenue from each sales channel in a given year (2021)
-- =====================================================
SELECT sales_channel, SUM(amount) AS total_revenue
FROM clinic_sales
WHERE
    strftime ('%Y', datetime) = '2021'
GROUP BY
    sales_channel;

-- =====================================================
-- Q2: Top 10 most valuable customers in a given year (2021)
-- =====================================================
SELECT uid, SUM(amount) AS total_spent
FROM clinic_sales
WHERE
    strftime ('%Y', datetime) = '2021'
GROUP BY
    uid
ORDER BY total_spent DESC
LIMIT 10;

-- =====================================================
-- Q3: Month-wise revenue, expense, profit, status (2021)
-- =====================================================
WITH
    revenue AS (
        SELECT strftime ('%m', datetime) AS month, SUM(amount) AS total_revenue
        FROM clinic_sales
        WHERE
            strftime ('%Y', datetime) = '2021'
        GROUP BY
            month
    ),
    expenses_data AS (
        SELECT strftime ('%m', datetime) AS month, SUM(amount) AS total_expense
        FROM expenses
        WHERE
            strftime ('%Y', datetime) = '2021'
        GROUP BY
            month
    )
SELECT
    r.month,
    r.total_revenue,
    IFNULL(e.total_expense, 0) AS total_expense,
    (
        r.total_revenue - IFNULL(e.total_expense, 0)
    ) AS profit,
    CASE
        WHEN (
            r.total_revenue - IFNULL(e.total_expense, 0)
        ) > 0 THEN 'Profitable'
        ELSE 'Not Profitable'
    END AS status
FROM revenue r
    LEFT JOIN expenses_data e ON r.month = e.month;

-- =====================================================
-- Q4: Most profitable clinic in each city for a given month (Feb 2021)
-- =====================================================
WITH
    clinic_profit AS (
        SELECT c.city, cs.cid, SUM(cs.amount) - IFNULL(SUM(e.amount), 0) AS profit
        FROM
            clinic_sales cs
            JOIN clinics c ON cs.cid = c.cid
            LEFT JOIN expenses e ON cs.cid = e.cid
            AND strftime ('%m', cs.datetime) = strftime ('%m', e.datetime)
        WHERE
            strftime ('%Y', cs.datetime) = '2021'
            AND strftime ('%m', cs.datetime) = '02'
        GROUP BY
            c.city,
            cs.cid
    ),
    ranked AS (
        SELECT *, RANK() OVER (
                PARTITION BY
                    city
                ORDER BY profit DESC
            ) AS rnk
        FROM clinic_profit
    )
SELECT *
FROM ranked
WHERE
    rnk = 1;

-- =====================================================
-- Q5: Second least profitable clinic in each state for a given month (Feb 2021)
-- =====================================================
WITH
    clinic_profit AS (
        SELECT c.state, cs.cid, SUM(cs.amount) - IFNULL(SUM(e.amount), 0) AS profit
        FROM
            clinic_sales cs
            JOIN clinics c ON cs.cid = c.cid
            LEFT JOIN expenses e ON cs.cid = e.cid
            AND strftime ('%m', cs.datetime) = strftime ('%m', e.datetime)
        WHERE
            strftime ('%Y', cs.datetime) = '2021'
            AND strftime ('%m', cs.datetime) = '02'
        GROUP BY
            c.state,
            cs.cid
    ),
    ranked AS (
        SELECT *, DENSE_RANK() OVER (
                PARTITION BY
                    state
                ORDER BY profit ASC
            ) AS rnk
        FROM clinic_profit
    )
SELECT *
FROM ranked
WHERE
    rnk = 2;
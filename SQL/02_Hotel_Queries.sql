-- PlatinumRx Assignment
-- File: 02_Hotel_Queries.sql
-- Description: SQL queries for Hotel Management System (Part A)

-- =====================================================
-- Q1: For every user, get user_id and last booked room_no
-- =====================================================
SELECT user_id, room_no
FROM (
    SELECT 
        b.user_id,
        b.room_no,
        b.booking_date,
        ROW_NUMBER() OVER (PARTITION BY b.user_id ORDER BY b.booking_date DESC) AS rn
    FROM bookings b
) t
WHERE rn = 1;


-- =====================================================
-- Q2: Get booking_id and total billing amount for bookings in November 2021
-- =====================================================
SELECT 
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc ON b.booking_id = bc.booking_id
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', b.booking_date) = '2021'
  AND strftime('%m', b.booking_date) = '11'
GROUP BY b.booking_id;


-- =====================================================
-- Q3: Get bill_id and bill amount for October 2021 where bill > 1000
-- =====================================================
SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', bc.bill_date) = '2021'
  AND strftime('%m', bc.bill_date) = '10'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;


-- =====================================================
-- Q4: Most and least ordered item for each month in 2021
-- =====================================================
WITH item_orders AS (
    SELECT 
        strftime('%m', bc.bill_date) AS month,
        bc.item_id,
        SUM(bc.item_quantity) AS total_qty
    FROM booking_commercials bc
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY month, bc.item_id
),
ranked_items AS (
    SELECT *,
        RANK() OVER (PARTITION BY month ORDER BY total_qty DESC) AS rnk_desc,
        RANK() OVER (PARTITION BY month ORDER BY total_qty ASC) AS rnk_asc
    FROM item_orders
)
SELECT 
    month,
    item_id,
    total_qty,
    CASE 
        WHEN rnk_desc = 1 THEN 'Most Ordered'
        WHEN rnk_asc = 1 THEN 'Least Ordered'
    END AS category
FROM ranked_items
WHERE rnk_desc = 1 OR rnk_asc = 1;


-- =====================================================
-- Q5: Customers with second highest bill per month in 2021
-- =====================================================
WITH bill_data AS (
    SELECT 
        b.user_id,
        strftime('%m', bc.bill_date) AS month,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM bookings b
    JOIN booking_commercials bc ON b.booking_id = bc.booking_id
    JOIN items i ON bc.item_id = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY b.user_id, month, bc.bill_id
),
ranked_bills AS (
    SELECT *,
        DENSE_RANK() OVER (PARTITION BY month ORDER BY bill_amount DESC) AS rnk
    FROM bill_data
)
SELECT 
    user_id,
    month,
    bill_id,
    bill_amount
FROM ranked_bills
WHERE rnk = 2;
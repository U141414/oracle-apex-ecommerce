-- Complex Queries for E-commerce Schema

-- 1. Query to find the top 5 best-selling products by total quantity sold
SELECT
    p.PRODUCT_NAME,
    SUM(oi.QUANTITY) AS TOTAL_QUANTITY_SOLD
FROM
    PRODUCTS p
JOIN
    ORDER_ITEMS oi ON p.PRODUCT_ID = oi.PRODUCT_ID
GROUP BY
    p.PRODUCT_NAME
ORDER BY
    TOTAL_QUANTITY_SOLD DESC
FETCH FIRST 5 ROWS ONLY;

-- 2. Query to find customers who have placed more than one order and their total spending
SELECT
    c.FIRST_NAME || ' ' || c.LAST_NAME AS CUSTOMER_NAME,
    COUNT(o.ORDER_ID) AS NUMBER_OF_ORDERS,
    SUM(o.TOTAL_AMOUNT) AS TOTAL_SPENT
FROM
    CUSTOMERS c
JOIN
    ORDERS o ON c.CUSTOMER_ID = o.CUSTOMER_ID
GROUP BY
    c.CUSTOMER_ID, c.FIRST_NAME, c.LAST_NAME
HAVING
    COUNT(o.ORDER_ID) > 1
ORDER BY
    TOTAL_SPENT DESC;

-- 3. Query to calculate the average rating for each product category
SELECT
    cat.CATEGORY_NAME,
    ROUND(AVG(r.RATING), 2) AS AVERAGE_RATING
FROM
    CATEGORIES cat
JOIN
    PRODUCTS p ON cat.CATEGORY_ID = p.CATEGORY_ID
JOIN
    REVIEWS r ON p.PRODUCT_ID = r.PRODUCT_ID
GROUP BY
    cat.CATEGORY_NAME
ORDER BY
    AVERAGE_RATING DESC;

-- 4. Query to find the total revenue generated per month (last 6 months)
-- Note: This query assumes ORDER_DATE is a TIMESTAMP WITH TIME ZONE.
SELECT
    TO_CHAR(o.ORDER_DATE, 'YYYY-MM') AS ORDER_MONTH,
    SUM(o.TOTAL_AMOUNT) AS MONTHLY_REVENUE
FROM
    ORDERS o
WHERE
    o.ORDER_DATE >= ADD_MONTHS(TRUNC(SYSDATE, 'MM'), -5) -- Start of 6 months ago
GROUP BY
    TO_CHAR(o.ORDER_DATE, 'YYYY-MM')
ORDER BY
    ORDER_MONTH DESC;

-- 5. Query to identify products that have low stock (less than 50) and have been ordered in the last 30 days
SELECT
    p.PRODUCT_NAME,
    p.STOCK_QUANTITY,
    MAX(o.ORDER_DATE) AS LAST_ORDER_DATE
FROM
    PRODUCTS p
JOIN
    ORDER_ITEMS oi ON p.PRODUCT_ID = oi.PRODUCT_ID
JOIN
    ORDERS o ON oi.ORDER_ID = o.ORDER_ID
WHERE
    p.STOCK_QUANTITY < 50
    AND o.ORDER_DATE >= SYSDATE - 30
GROUP BY
    p.PRODUCT_ID, p.PRODUCT_NAME, p.STOCK_QUANTITY
ORDER BY
    p.STOCK_QUANTITY ASC;

-- 6. Query to find the customer who spent the most in a single order
SELECT
    c.FIRST_NAME || ' ' || c.LAST_NAME AS CUSTOMER_NAME,
    o.ORDER_ID,
    o.TOTAL_AMOUNT
FROM
    ORDERS o
JOIN
    CUSTOMERS c ON o.CUSTOMER_ID = c.CUSTOMER_ID
ORDER BY
    o.TOTAL_AMOUNT DESC
FETCH FIRST 1 ROW ONLY;

-- 7. Query to find the products that have not been ordered yet
SELECT
    p.PRODUCT_NAME
FROM
    PRODUCTS p
LEFT JOIN
    ORDER_ITEMS oi ON p.PRODUCT_ID = oi.PRODUCT_ID
WHERE
    oi.PRODUCT_ID IS NULL;

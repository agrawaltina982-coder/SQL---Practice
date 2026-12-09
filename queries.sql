-- Revenue below excludes Cancelled orders unless stated otherwise.

-- Q1: Total revenue, order count and average order value (aggregation)
SELECT COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue,
       ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled';

-- Q2: Revenue by product category (JOIN + GROUP BY)
SELECT p.category,
       SUM(oi.quantity) AS units_sold,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN orders o   ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
WHERE o.status <> 'Cancelled'
GROUP BY p.category
ORDER BY revenue DESC;

-- Q3: Top 5 customers by spend (JOIN, GROUP BY, ORDER BY, LIMIT)
SELECT c.customer_id, c.name, c.city,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spent
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY c.customer_id, c.name, c.city
ORDER BY total_spent DESC
LIMIT 5;

-- Q4: Monthly revenue (date functions)
SELECT strftime('%Y-%m', o.order_date) AS month,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY month
ORDER BY month;

-- Q5: Customers who never placed an order (LEFT JOIN + IS NULL)
SELECT c.customer_id, c.name, c.city
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL
ORDER BY c.customer_id
LIMIT 10;

-- Q6: Customers who spent more than the average customer (subquery)
SELECT c.name, ROUND(t.spent, 2) AS spent
FROM (
    SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS spent
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY o.customer_id
) t
JOIN customers c ON c.customer_id = t.customer_id
WHERE t.spent > (
    SELECT AVG(spent) FROM (
        SELECT SUM(oi.quantity * oi.unit_price) AS spent
        FROM orders o
        JOIN order_items oi ON oi.order_id = o.order_id
        WHERE o.status <> 'Cancelled'
        GROUP BY o.customer_id
    )
)
ORDER BY spent DESC
LIMIT 10;

-- Q7: Rank products by revenue inside each category (RANK window function)
WITH product_rev AS (
    SELECT p.category, p.name,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM order_items oi
    JOIN orders o   ON o.order_id = oi.order_id
    JOIN products p ON p.product_id = oi.product_id
    WHERE o.status <> 'Cancelled'
    GROUP BY p.category, p.name
)
SELECT category, name, ROUND(revenue, 2) AS revenue,
       RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rank_in_category
FROM product_rev
ORDER BY category, rank_in_category;

-- Q8: Running total of monthly revenue (SUM OVER)
WITH monthly AS (
    SELECT strftime('%Y-%m', o.order_date) AS month,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY month
)
SELECT month, ROUND(revenue, 2) AS revenue,
       ROUND(SUM(revenue) OVER (ORDER BY month), 2) AS running_total
FROM monthly
ORDER BY month;

-- Q9: Month-over-month revenue growth % (LAG)
WITH monthly AS (
    SELECT strftime('%Y-%m', o.order_date) AS month,
           SUM(oi.quantity * oi.unit_price) AS revenue
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY month
)
SELECT month, ROUND(revenue, 2) AS revenue,
       ROUND(LAG(revenue) OVER (ORDER BY month), 2) AS prev_month,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month), 1) AS growth_pct
FROM monthly
ORDER BY month;

-- Q10: Customer segments by lifetime value (CTE + CASE)
WITH ltv AS (
    SELECT o.customer_id, SUM(oi.quantity * oi.unit_price) AS spent
    FROM orders o
    JOIN order_items oi ON oi.order_id = o.order_id
    WHERE o.status <> 'Cancelled'
    GROUP BY o.customer_id
)
SELECT CASE WHEN spent >= 20000 THEN 'High'
            WHEN spent >= 8000  THEN 'Medium'
            ELSE 'Low' END AS segment,
       COUNT(*) AS customers,
       ROUND(AVG(spent), 2) AS avg_spent
FROM ltv
GROUP BY segment
ORDER BY avg_spent DESC;

-- Q11: Best-selling product per category (ROW_NUMBER)
WITH ranked AS (
    SELECT p.category, p.name, SUM(oi.quantity) AS units,
           ROW_NUMBER() OVER (PARTITION BY p.category ORDER BY SUM(oi.quantity) DESC) AS rn
    FROM order_items oi
    JOIN orders o   ON o.order_id = oi.order_id
    JOIN products p ON p.product_id = oi.product_id
    WHERE o.status <> 'Cancelled'
    GROUP BY p.category, p.name
)
SELECT category, name, units FROM ranked WHERE rn = 1 ORDER BY category;

-- Q12: Repeat customers with 3+ delivered orders (HAVING)
SELECT c.name, COUNT(*) AS delivered_orders
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
WHERE o.status = 'Delivered'
GROUP BY c.customer_id, c.name
HAVING COUNT(*) >= 3
ORDER BY delivered_orders DESC, c.name
LIMIT 10;

-- Q13: Average order value by city (multi-table JOIN)
SELECT c.city,
       COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(oi.quantity * oi.unit_price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id = o.order_id
WHERE o.status <> 'Cancelled'
GROUP BY c.city
ORDER BY avg_order_value DESC;

-- Q14: Products that were never sold (NOT EXISTS)
SELECT p.product_id, p.name, p.category
FROM products p
WHERE NOT EXISTS (SELECT 1 FROM order_items oi WHERE oi.product_id = p.product_id);

-- Q15: Cancellation rate per category (conditional aggregation)
SELECT p.category,
       COUNT(DISTINCT o.order_id) AS orders,
       SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_lines,
       ROUND(100.0 * SUM(CASE WHEN o.status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*), 1) AS cancel_pct
FROM order_items oi
JOIN orders o   ON o.order_id = oi.order_id
JOIN products p ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY cancel_pct DESC;

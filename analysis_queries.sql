-- Total Revenue
SELECT SUM(p.price * oi.quantity) AS total_revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id;

-- Top Selling Products
SELECT p.product_name,
SUM(oi.quantity) AS total_sold
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC;

-- Revenue by Category
SELECT p.category,
SUM(p.price * oi.quantity) AS revenue
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Customers with Most Orders
SELECT c.name,
COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC;

--Average order value 
SELECT AVG(order_total)
FROM(
SELECT o.order_id,
SUM(p.price * oi.quantity) AS order_total
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY o.order_id
) AS order_values;

--Rank product by revenue
SELECT p.product_name,
SUM(p.price * oi.quantity) AS revenue,
RANK() OVER(ORDER BY SUM(p.price * oi.quantity) DESC) AS revenue_rank
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name;

--Top customer in each city
SELECT *
FROM(
SELECT c.city,
c.name,
COUNT(o.order_id) AS total_orders,
RANK() OVER(PARTITION BY c.city ORDER BY COUNT(o.order_id) DESC) AS rank
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.city,c.name
) ranked
WHERE rank = 1;

--Running total of sales
SELECT o.order_date,
SUM(p.price * oi.quantity) AS daily_sales,
SUM(SUM(p.price * oi.quantity)) OVER(ORDER BY o.order_date) AS running_total
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
JOIN products p
ON oi.product_id = p.product_id
GROUP BY o.order_date
ORDER BY o.order_date;
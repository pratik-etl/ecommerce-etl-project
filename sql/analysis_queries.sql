USE sales_project;

SELECT COUNT(*) AS total_rows
FROM sales_data;

SELECT SUM(quantity * price) AS total_revenue
FROM sales_data;

SELECT category, SUM(quantity * price) AS revenue
FROM sales_data
GROUP BY category
ORDER BY revenue DESC;

SELECT city, SUM(quantity * price) AS revenue
FROM sales_data
GROUP BY city
ORDER BY revenue DESC;

SELECT payment_mode, COUNT(*) AS total_orders
FROM sales_data
GROUP BY payment_mode;

SELECT product, SUM(quantity) AS total_quantity
FROM sales_data
GROUP BY product
ORDER BY total_quantity DESC;

SELECT product, SUM(quantity * price) AS revenue
FROM sales_data
GROUP BY product
ORDER BY revenue DESC
LIMIT 5;

SELECT customer_name, SUM(quantity * price) AS revenue
FROM sales_data
GROUP BY customer_name
ORDER BY revenue DESC
LIMIT 5;

SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(quantity * price) AS revenue
FROM sales_data
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;

SELECT category, SUM(quantity) AS total_quantity
FROM sales_data
GROUP BY category
ORDER BY total_quantity DESC;
SELECT
    COUNT(*) AS total_orders,
    COUNT(customer_id) AS registered_orders,
    COUNT(rating) AS rated_orders
FROM orders;


SELECT
    status,
    COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity
FROM orders
GROUP BY status;


SELECT
    customer_id,
    SUM(quantity * unit_price) AS revenue
FROM orders
WHERE status = 'Delivered'
GROUP BY customer_id
HAVING SUM(quantity * unit_price) > 5000;


SELECT
    c.id,
    c.name,
    COUNT(*) AS count_1,
    COUNT(o.id) AS count_2
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
GROUP BY c.id, c.name;


SELECT
    p.category,
    COUNT(o.id) AS total_orders,
    SUM(o.quantity * o.unit_price) AS revenue
FROM products AS p
JOIN orders AS o
ON p.id = o.product_id
JOIN customers AS c
ON c.id = o.customer_id
WHERE c.city = 'Chennai'
AND o.status = 'Delivered'
GROUP BY p.category
HAVING SUM(o.quantity * o.unit_price) >= 5000;


SELECT
    category,
    AVG(price) AS average_price
FROM products
GROUP BY category;


SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
WHERE customer_id IS NOT NULL
GROUP BY customer_id
HAVING COUNT(*) > 2;


SELECT
    product_id,
    SUM(quantity * unit_price) AS revenue
FROM orders
WHERE status = 'Delivered'
GROUP BY product_id;


SELECT
    c.id,
    c.name,
    COUNT(o.id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
GROUP BY c.id, c.name;


SELECT
    c.id,
    c.name,
    COUNT(o.id) AS total_orders
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
AND o.status = 'Delivered'
GROUP BY c.id, c.name;


SELECT
    COUNT(*) AS total_products,
    SUM(stock) AS total_stock,
    AVG(price) AS average_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM products;


SELECT
    category,
    COUNT(*) AS product_count,
    SUM(price * stock) AS inventory_value
FROM products
GROUP BY category;


SELECT
    category,
    COUNT(*) AS product_count,
    AVG(price) AS average_price
FROM products
WHERE price BETWEEN 500 AND 5000
AND stock > 0
GROUP BY category;


SELECT
    c.id AS customer_id,
    c.name AS customer_name,
    COUNT(o.id) AS total_orders,
    SUM(o.quantity * o.unit_price) AS total_spent
FROM customers AS c
JOIN orders AS o
ON c.id = o.customer_id
WHERE o.status = 'Delivered'
GROUP BY c.id, c.name;


SELECT
    p.category,
    SUM(o.quantity * o.unit_price) AS total_revenue
FROM products AS p
JOIN orders AS o
ON p.id = o.product_id
WHERE o.status = 'Delivered'
GROUP BY p.category
HAVING SUM(o.quantity * o.unit_price) > 5000;


SELECT
    p.id AS product_id,
    p.name AS product_name,
    COUNT(o.rating) AS rating_count,
    AVG(o.rating) AS average_rating
FROM products AS p
JOIN orders AS o
ON p.id = o.product_id
WHERE o.status = 'Delivered'
GROUP BY p.id, p.name
HAVING COUNT(o.rating) >= 2;


SELECT
    p.id AS product_id,
    p.name AS product_name,
    COUNT(o.id) AS total_orders,
    COALESCE(SUM(o.quantity), 0) AS total_quantity
FROM products AS p
LEFT JOIN orders AS o
ON p.id = o.product_id
GROUP BY p.id, p.name;


SELECT
    c.id AS customer_id,
    c.name AS customer_name,
    c.city,
    COUNT(o.id) AS total_orders,
    SUM(o.quantity * o.unit_price) AS total_spent
FROM customers AS c
JOIN orders AS o
ON c.id = o.customer_id
WHERE c.city IN ('Chennai', 'Bangalore')
AND o.status = 'Delivered'
GROUP BY c.id, c.name, c.city
HAVING COUNT(o.id) >= 2
AND SUM(o.quantity * o.unit_price) > 5000;


SELECT
    c.city,
    COUNT(o.id) AS total_orders,
    SUM(o.quantity) AS units_sold,
    SUM(o.quantity * o.unit_price) AS total_revenue
FROM customers AS c
JOIN orders AS o
ON c.id = o.customer_id
JOIN products AS p
ON p.id = o.product_id
WHERE p.category = 'Electronics'
AND o.status = 'Delivered'
GROUP BY c.city
HAVING SUM(o.quantity * o.unit_price) >= 5000;


SELECT
    c.id AS customer_id,
    c.name AS customer_name,
    c.city,
    COUNT(o.id) AS delivered_orders
FROM customers AS c
LEFT JOIN orders AS o
ON c.id = o.customer_id
AND o.status = 'Delivered'
GROUP BY c.id, c.name, c.city
HAVING COUNT(o.id) = 0;

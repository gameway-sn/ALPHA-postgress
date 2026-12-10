-- =====================================================
-- SECTIONS 6–8: COMPLETE CODE-ALONG
-- =====================================================


-- =====================================================
-- DATABASE SETUP
-- =====================================================

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL
);

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    price NUMERIC(10,2) NOT NULL,
    weight NUMERIC(10,2) NOT NULL
);

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    product_id INTEGER NOT NULL REFERENCES products(id),
    paid BOOLEAN NOT NULL DEFAULT FALSE
);


INSERT INTO users (first_name, last_name) VALUES
('Arun', 'Kumar'),
('Priya', 'Sharma'),
('Vijay', 'Raj'),
('Divya', 'Devi');


INSERT INTO products (name, department, price, weight) VALUES
('Laptop', 'Electronics', 60000, 2),
('Phone', 'Electronics', 30000, 0.2),
('Headphones', 'Electronics', 3000, 0.3),
('Keyboard', 'Electronics', 2000, 0.5),
('Chair', 'Furniture', 5000, 8),
('Table', 'Furniture', 8000, 15),
('Mouse', 'Electronics', 1000, 0.1),
('Watch', 'Accessories', 3000, 0.1);


INSERT INTO orders (user_id, product_id, paid) VALUES
(1, 1, TRUE),
(1, 7, TRUE),
(2, 2, FALSE),
(2, 3, TRUE),
(3, 2, TRUE),
(3, 5, FALSE);


-- Inspect the tables

SELECT * FROM users;
SELECT * FROM products;
SELECT * FROM orders;


-- =====================================================
-- SECTION 6: WORKING WITH LARGE DATASETS
-- =====================================================


-- 1. Count paid and unpaid orders

SELECT paid, COUNT(*) AS total_orders
FROM orders
GROUP BY paid;


-- 2. Display users and their payment status

SELECT
    u.first_name,
    u.last_name,
    o.paid
FROM users AS u
JOIN orders AS o
    ON u.id = o.user_id;


-- 3. Same JOIN from the opposite direction

SELECT
    u.first_name,
    u.last_name,
    o.paid
FROM orders AS o
JOIN users AS u
    ON o.user_id = u.id;


-- 4. Joining all three tables

SELECT
    u.first_name,
    p.name AS product_name,
    p.price,
    o.paid
FROM orders AS o
JOIN users AS u
    ON o.user_id = u.id
JOIN products AS p
    ON o.product_id = p.id;


-- 5. Count orders placed by every user
-- Include users with zero orders

SELECT
    u.id,
    u.first_name,
    COUNT(o.id) AS total_orders
FROM users AS u
LEFT JOIN orders AS o
    ON u.id = o.user_id
GROUP BY u.id, u.first_name;


-- =====================================================
-- SECTION 7: SORTING RECORDS
-- =====================================================


-- 6. Default ascending order

SELECT *
FROM products
ORDER BY price;


-- 7. Explicit ascending order

SELECT *
FROM products
ORDER BY price ASC;


-- 8. Descending order

SELECT *
FROM products
ORDER BY price DESC;


-- 9. Alphabetical sorting

SELECT *
FROM products
ORDER BY name ASC;


-- 10. Reverse alphabetical sorting

SELECT *
FROM products
ORDER BY name DESC;


-- 11. Sorting by multiple columns

SELECT name, price, weight
FROM products
ORDER BY price ASC, weight ASC;


-- 12. Different sorting directions

SELECT name, price, weight
FROM products
ORDER BY price ASC, weight DESC;


-- 13. Sorting by three columns

SELECT *
FROM products
ORDER BY department ASC, price DESC, id ASC;


-- 14. Deterministic sorting using primary key

SELECT *
FROM products
ORDER BY price ASC, id ASC;


-- 15. Sorting using a calculated value

SELECT
    name,
    price,
    weight,
    price / weight AS ratio
FROM products
ORDER BY ratio DESC, id ASC;


-- =====================================================
-- LIMIT AND OFFSET
-- =====================================================


-- 16. Retrieve at most three records

SELECT *
FROM products
LIMIT 3;


-- 17. Three most expensive products

SELECT name, price
FROM products
ORDER BY price DESC, id ASC
LIMIT 3;


-- 18. Three cheapest products

SELECT name, price
FROM products
ORDER BY price ASC, id ASC
LIMIT 3;


-- 19. Cheapest product

SELECT name, price
FROM products
ORDER BY price ASC, id ASC
LIMIT 1;


-- 20. Limit greater than available records
-- Returns all eight products

SELECT *
FROM products
LIMIT 1000;


-- 21. Returns zero records

SELECT *
FROM products
LIMIT 0;


-- 22. Skip the first two most expensive products

SELECT name, price
FROM products
ORDER BY price DESC, id ASC
OFFSET 2;


-- 23. Second and third most expensive products

SELECT name, price
FROM products
ORDER BY price DESC, id ASC
LIMIT 2 OFFSET 1;


-- 24. Alternative syntax

SELECT name, price
FROM products
ORDER BY price DESC, id ASC
OFFSET 1 LIMIT 2;


-- =====================================================
-- OFFSET-BASED PAGINATION
-- =====================================================

-- Formula:
-- OFFSET = (page_number - 1) * page_size


-- 25. Page 1

SELECT *
FROM products
ORDER BY id
LIMIT 3 OFFSET 0;


-- 26. Page 2

SELECT *
FROM products
ORDER BY id
LIMIT 3 OFFSET 3;


-- 27. Page 3

SELECT *
FROM products
ORDER BY id
LIMIT 3 OFFSET 6;


-- =====================================================
-- KEYSET PAGINATION
-- Additional engineering concept
-- =====================================================


-- 28. First page

SELECT *
FROM products
ORDER BY id
LIMIT 3;


-- 29. Second page
-- Last retrieved ID was 3

SELECT *
FROM products
WHERE id > 3
ORDER BY id
LIMIT 3;


-- 30. Third page
-- Last retrieved ID was 6

SELECT *
FROM products
WHERE id > 6
ORDER BY id
LIMIT 3;


-- =====================================================
-- CUMULATIVE SORTING AND AGGREGATION
-- =====================================================


-- 31. Two departments with the highest average price

SELECT
    department,
    AVG(price) AS average_price
FROM products
GROUP BY department
ORDER BY average_price DESC
LIMIT 2;


-- 32. Combine WHERE, GROUP BY, HAVING, ORDER BY, LIMIT

SELECT
    department,
    AVG(price) AS average_price
FROM products
WHERE price >= 2000
GROUP BY department
HAVING COUNT(*) >= 2
ORDER BY average_price DESC
LIMIT 2;


-- 33. Two users with the highest spending
-- Uses current product prices, not historical prices

SELECT
    u.id,
    u.first_name,
    SUM(p.price) AS total_spent
FROM users AS u
JOIN orders AS o
    ON u.id = o.user_id
JOIN products AS p
    ON o.product_id = p.id
WHERE o.paid = TRUE
GROUP BY u.id, u.first_name
ORDER BY total_spent DESC, u.id ASC
LIMIT 2;


-- =====================================================
-- SECTION 8: UNIONS AND INTERSECTIONS WITH SETS
-- =====================================================


-- 34. Query A: Four most expensive products

SELECT *
FROM products
ORDER BY price DESC, id ASC
LIMIT 4;


-- 35. Query B: Four highest price-to-weight ratios

SELECT *
FROM products
ORDER BY price / weight DESC, id ASC
LIMIT 4;


-- =====================================================
-- UNION
-- Combines results and removes duplicates
-- =====================================================


-- 36. Combine the results of both queries
-- Expected: 6 unique products

(
    SELECT *
    FROM products
    ORDER BY price DESC, id ASC
    LIMIT 4
)
UNION
(
    SELECT *
    FROM products
    ORDER BY price / weight DESC, id ASC
    LIMIT 4
);


-- 37. Simple UNION without parentheses

SELECT name
FROM products
WHERE department = 'Electronics'

UNION

SELECT name
FROM products
WHERE department = 'Furniture';


-- 38. Furniture products OR products costing >= 5000

SELECT name
FROM products
WHERE department = 'Furniture'

UNION

SELECT name
FROM products
WHERE price >= 5000;


-- 39. Equivalent query using WHERE and OR
-- Equivalent here because our product names are unique

SELECT name
FROM products
WHERE department = 'Furniture'
   OR price >= 5000;


-- =====================================================
-- UNION ALL
-- Combines results and preserves duplicates
-- =====================================================


-- 40. Expected: 8 rows

(
    SELECT *
    FROM products
    ORDER BY price DESC, id ASC
    LIMIT 4
)
UNION ALL
(
    SELECT *
    FROM products
    ORDER BY price / weight DESC, id ASC
    LIMIT 4
);


-- 41. UNION ALL with overlapping conditions

SELECT name
FROM products
WHERE department = 'Furniture'

UNION ALL

SELECT name
FROM products
WHERE price >= 5000;


-- =====================================================
-- SET OPERATOR COMPATIBILITY RULES
-- =====================================================


-- 42. Same number of columns

SELECT name, price
FROM products

UNION

SELECT name, price
FROM products;


-- 43. Different column counts: ERROR
-- Uncomment to test

-- SELECT name, price FROM products
-- UNION
-- SELECT name FROM products;


-- 44. Incompatible data types: ERROR
-- Uncomment to test

-- SELECT name FROM products
-- UNION
-- SELECT price FROM products;


-- 45. Compatible numeric data types

SELECT 100
UNION
SELECT 200.50;


-- 46. Column names do NOT need to match
-- Output column name comes from the first query

SELECT first_name AS customer_name
FROM users

UNION

SELECT name AS product_name
FROM products;


-- 47. Explicit type conversion

SELECT name AS value
FROM products

UNION

SELECT price::TEXT
FROM products;


-- =====================================================
-- DUPLICATE HANDLING
-- =====================================================


-- 48. Duplicate prices are removed
-- Expected: one row containing 3000

SELECT price
FROM products
WHERE id = 3

UNION

SELECT price
FROM products
WHERE id = 8;


-- 49. Complete selected rows are different
-- Expected: two rows

SELECT name, price
FROM products
WHERE id = 3

UNION

SELECT name, price
FROM products
WHERE id = 8;


-- 50. UNION removes duplicates within a query too
-- Expected: one row containing 1

VALUES (1), (1), (1)

UNION

VALUES (1), (1);


-- =====================================================
-- PARENTHESES, SORTING AND LIMITING
-- =====================================================


-- 51. Apply LIMIT separately to each query

(
    SELECT name, price
    FROM products
    ORDER BY price DESC, id ASC
    LIMIT 2
)
UNION
(
    SELECT name, price
    FROM products
    ORDER BY price ASC, id ASC
    LIMIT 2
);


-- 52. Apply ORDER BY and LIMIT to the combined result

SELECT name, price
FROM products
WHERE department = 'Electronics'

UNION

SELECT name, price
FROM products
WHERE department = 'Furniture'

ORDER BY price DESC
LIMIT 2;


-- 53. Individual sorting and final sorting

(
    SELECT id, name, price, weight
    FROM products
    ORDER BY price DESC, id ASC
    LIMIT 4
)
UNION
(
    SELECT id, name, price, weight
    FROM products
    ORDER BY price / weight DESC, id ASC
    LIMIT 4
)
ORDER BY price DESC, id ASC;


-- =====================================================
-- INTERSECT
-- Returns common distinct rows
-- =====================================================


-- 54. Products present in both top-four lists
-- Expected: Laptop and Phone

(
    SELECT *
    FROM products
    ORDER BY price DESC, id ASC
    LIMIT 4
)
INTERSECT
(
    SELECT *
    FROM products
    ORDER BY price / weight DESC, id ASC
    LIMIT 4
);


-- 55. Electronics products costing at least 10000

SELECT name
FROM products
WHERE department = 'Electronics'

INTERSECT

SELECT name
FROM products
WHERE price >= 10000;


-- 56. Users with both paid and unpaid orders
-- Expected: user IDs 2 and 3

SELECT user_id
FROM orders
WHERE paid = TRUE

INTERSECT

SELECT user_id
FROM orders
WHERE paid = FALSE;


-- 57. Incorrect approach for the above requirement
-- Returns zero rows

SELECT user_id
FROM orders
WHERE paid = TRUE AND paid = FALSE;


-- 58. Products appearing in both paid and unpaid orders
-- Expected: product ID 2

SELECT product_id
FROM orders
WHERE paid = TRUE

INTERSECT

SELECT product_id
FROM orders
WHERE paid = FALSE;


-- =====================================================
-- INTERSECT ALL
-- Preserves matching duplicate occurrences
-- =====================================================


-- 59. Normal INTERSECT
-- Expected: 2

VALUES (1), (2), (2), (2), (3)

INTERSECT

VALUES (2), (2), (4);


-- 60. INTERSECT ALL
-- Expected: 2, 2

VALUES (1), (2), (2), (2), (3)

INTERSECT ALL

VALUES (2), (2), (4);


-- =====================================================
-- EXCEPT
-- Returns distinct rows exclusive to the first query
-- =====================================================


-- 61. Expensive products excluding high-ratio products
-- Expected: Table and Chair

(
    SELECT *
    FROM products
    ORDER BY price DESC, id ASC
    LIMIT 4
)
EXCEPT
(
    SELECT *
    FROM products
    ORDER BY price / weight DESC, id ASC
    LIMIT 4
);


-- 62. Reverse EXCEPT
-- Expected: Watch and Headphones

(
    SELECT *
    FROM products
    ORDER BY price / weight DESC, id ASC
    LIMIT 4
)
EXCEPT
(
    SELECT *
    FROM products
    ORDER BY price DESC, id ASC
    LIMIT 4
);


-- 63. Users who have never placed an order
-- Expected: user ID 4

SELECT id
FROM users

EXCEPT

SELECT user_id
FROM orders;


-- 64. Alternative using LEFT JOIN

SELECT u.id, u.first_name
FROM users AS u
LEFT JOIN orders AS o
    ON u.id = o.user_id
WHERE o.id IS NULL;


-- 65. Products that have never been ordered
-- Expected: product IDs 4, 6, 8

SELECT id
FROM products

EXCEPT

SELECT product_id
FROM orders;


-- 66. Users who have never paid for an order
-- Includes users who have never ordered

SELECT id
FROM users

EXCEPT

SELECT user_id
FROM orders
WHERE paid = TRUE;


-- 67. Users who placed unpaid orders
-- but have never placed a paid order
-- Expected: zero rows in our dataset

SELECT user_id
FROM orders
WHERE paid = FALSE

EXCEPT

SELECT user_id
FROM orders
WHERE paid = TRUE;


-- =====================================================
-- EXCEPT ALL
-- Subtracts matching occurrences
-- =====================================================


-- 68. Normal EXCEPT
-- Expected: 1, 3

VALUES (1), (2), (2), (2), (3)

EXCEPT

VALUES (2), (2), (4);


-- 69. EXCEPT ALL
-- Expected: 1, 2, 3

VALUES (1), (2), (2), (2), (3)

EXCEPT ALL

VALUES (2), (2), (4);


-- =====================================================
-- ALL SIX SET OPERATORS COMPARISON
-- =====================================================


-- 70. UNION
-- Expected: 1, 2, 3, 4

VALUES (1), (2), (2), (2), (3)
UNION
VALUES (2), (2), (4)
ORDER BY 1;


-- 71. UNION ALL
-- Expected: 1, 2, 2, 2, 2, 2, 3, 4

VALUES (1), (2), (2), (2), (3)
UNION ALL
VALUES (2), (2), (4)
ORDER BY 1;


-- 72. INTERSECT
-- Expected: 2

VALUES (1), (2), (2), (2), (3)
INTERSECT
VALUES (2), (2), (4)
ORDER BY 1;


-- 73. INTERSECT ALL
-- Expected: 2, 2

VALUES (1), (2), (2), (2), (3)
INTERSECT ALL
VALUES (2), (2), (4)
ORDER BY 1;


-- 74. EXCEPT
-- Expected: 1, 3

VALUES (1), (2), (2), (2), (3)
EXCEPT
VALUES (2), (2), (4)
ORDER BY 1;


-- 75. EXCEPT ALL
-- Expected: 1, 2, 3

VALUES (1), (2), (2), (2), (3)
EXCEPT ALL
VALUES (2), (2), (4)
ORDER BY 1;


-- =====================================================
-- SET OPERATOR PRECEDENCE
-- =====================================================


-- 76. INTERSECT has higher precedence
-- Expected: 1

SELECT 1
UNION
SELECT 2
INTERSECT
SELECT 3;


-- 77. Explicitly demonstrate default precedence
-- Expected: 1

SELECT 1
UNION
(
    SELECT 2
    INTERSECT
    SELECT 3
);


-- 78. Change precedence with parentheses
-- Expected: zero rows

(
    SELECT 1
    UNION
    SELECT 2
)
INTERSECT
SELECT 3;


-- 79. UNION and EXCEPT have equal precedence
-- Evaluated from left to right
-- Expected: 2

SELECT 1
UNION
SELECT 2
EXCEPT
SELECT 1;


-- =====================================================
-- FINAL CUMULATIVE EXAMPLES
-- =====================================================


-- 80. Departments having at least one product
-- costing less than 2000 OR having more than two products

SELECT department
FROM products
WHERE price < 2000

UNION

SELECT department
FROM products
GROUP BY department
HAVING COUNT(*) > 2;


-- 81. Users who purchased both a phone and headphones

SELECT user_id
FROM orders
WHERE product_id = 2

INTERSECT

SELECT user_id
FROM orders
WHERE product_id = 3;


-- 82. Users who have ordered a phone but not headphones

SELECT user_id
FROM orders
WHERE product_id = 2

EXCEPT

SELECT user_id
FROM orders
WHERE product_id = 3;


-- 83. Combine three most expensive and
-- three highest price-to-weight ratio products
-- Remove duplicates and sort the final result

(
    SELECT id, name, price, weight
    FROM products
    ORDER BY price DESC, id ASC
    LIMIT 3
)
UNION
(
    SELECT id, name, price, weight
    FROM products
    ORDER BY price / weight DESC, id ASC
    LIMIT 3
)
ORDER BY price DESC, id ASC;


-- =====================================================
-- END OF SECTIONS 6–8 CODE-ALONG
-- =====================================================

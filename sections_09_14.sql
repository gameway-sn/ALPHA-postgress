-- PostgreSQL course | Sections 09-14
-- Mini code-along: product and order analytics
-- Run the whole script in one session. ROLLBACK removes the demo tables.

BEGIN;

-- 1. Data types, keys and constraints
CREATE TEMP TABLE demo_products (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    department TEXT NOT NULL,
    price NUMERIC(10, 2) NOT NULL CHECK (price > 0),
    stock INTEGER NOT NULL DEFAULT 0 CHECK (stock >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (name, department)
);

CREATE TEMP TABLE demo_orders (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES demo_products(id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    delivery_at TIMESTAMPTZ NOT NULL,
    CHECK (delivery_at > created_at)
);

INSERT INTO demo_products (name, department, price, stock) VALUES
    ('Teddy', 'Toys', 200, 10),
    ('Puzzle', 'Toys', 300, 5),
    ('Keyboard', 'Electronics', 600, 8),
    ('Mouse', 'Electronics', 150, 12);

INSERT INTO demo_products (name, department, price)
VALUES ('Chair', 'Furniture', 800); -- stock defaults to 0

INSERT INTO demo_orders (product_id, quantity, delivery_at) VALUES
    (1, 2, NOW() + INTERVAL '3 days'),
    (3, 1, NOW() + INTERVAL '5 days'),
    (3, 2, NOW() + INTERVAL '5 days');

-- 2. Scalar subquery: products priced above the overall average
SELECT name, price FROM demo_products
WHERE price > (SELECT AVG(price) FROM demo_products);

-- 3. Derived table: highest department average
SELECT MAX(avg_price) AS highest_average
FROM (
    SELECT AVG(price) AS avg_price
    FROM demo_products GROUP BY department
) AS d;

-- 4. IN: products with orders; ALL: products pricier than every toy
SELECT name FROM demo_products
WHERE id IN (SELECT product_id FROM demo_orders);

SELECT name FROM demo_products
WHERE price > ALL (SELECT price FROM demo_products WHERE department = 'Toys');

-- 5. Correlated subquery: highest-priced product(s) per department
SELECT p.name, p.department, p.price FROM demo_products AS p
WHERE p.price = (SELECT MAX(q.price) FROM demo_products AS q
                 WHERE q.department = p.department);

-- 6. DISTINCT and conditional expressions
SELECT COUNT(DISTINCT department) AS department_count FROM demo_products;

SELECT name, GREATEST(30, price * 0.05) AS service_fee,
       LEAST(price * 0.20, 100) AS discount,
       CASE WHEN stock = 0 THEN 'Out of stock' ELSE 'Available' END AS status
FROM demo_products;

-- 7. Date arithmetic: order delivery duration
SELECT id, created_at, delivery_at, delivery_at - created_at AS delivery_time
FROM demo_orders;

-- 8. Constraint migration: add a rule to an existing table
ALTER TABLE demo_products ADD CONSTRAINT nonblank_name CHECK (TRIM(name) <> '');

-- Optional: execute this before ROLLBACK to observe a CHECK violation:
-- INSERT INTO demo_products (name, department, price) VALUES ('Invalid', 'Toys', -50);
-- After the expected error, execute ROLLBACK to reset the transaction.

ROLLBACK;

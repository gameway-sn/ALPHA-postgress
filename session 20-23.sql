CREATE TABLE index_demo (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    age INTEGER,
    status VARCHAR(15),
    bio TEXT
);

INSERT INTO index_demo (username, age, status, bio)
SELECT
    'user_' || n,
    18 + (n % 50),
    CASE
        WHEN n % 100 = 0 THEN 'pending'
        ELSE 'active'
    END,
    REPEAT('a', 100)
FROM generate_series(1, 1000000) AS g(n);

ANALYZE index_demo;

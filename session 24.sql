CREATE TABLE query_tuning_demo (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username TEXT NOT NULL,
    status TEXT NOT NULL,
    bio TEXT
);

INSERT INTO query_tuning_demo (username, status, bio)
SELECT
    'user_' || i,
    CASE
        WHEN i % 100 = 0 THEN 'banned'
        WHEN i % 10 = 0 THEN 'inactive'
        ELSE 'active'
    END,
    REPEAT('a', 100)
FROM generate_series(1, 100000) AS g(i);

CREATE INDEX demo_username_idx
ON query_tuning_demo(username);

CREATE INDEX demo_status_idx
ON query_tuning_demo(status);

ANALYZE query_tuning_demo;

-- Inspect actual data distribution
SELECT status, COUNT(*)
FROM query_tuning_demo
GROUP BY status;

-- Inspect column statistics
SELECT
    attname,
    avg_width,
    n_distinct,
    most_common_vals,
    most_common_freqs,
    correlation
FROM pg_stats
WHERE schemaname = 'public'
AND tablename = 'query_tuning_demo';

-- Retrieve one specific user
EXPLAIN ANALYZE
SELECT *
FROM query_tuning_demo
WHERE username = 'user_500';

-- Retrieve 1% of users
EXPLAIN ANALYZE
SELECT *
FROM query_tuning_demo
WHERE status = 'banned';

-- Retrieve 90% of users
EXPLAIN ANALYZE
SELECT *
FROM query_tuning_demo
WHERE status = 'active';


INSERT INTO sales (product_id, sale_date, quantity, price)
SELECT
    (n % 20) + 1 AS product_id,
    DATE '2026-01-01' + (n % 334) AS sale_date,
    (n % 10) + 1 AS quantity,
    ROUND((100 + random() * 9900)::numeric, 2) AS price
FROM generate_series(1, 99) AS n;

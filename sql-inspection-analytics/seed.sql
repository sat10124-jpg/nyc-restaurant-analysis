-- Deterministic demo data. Names, scores, dates, and violations are fictional.
WITH RECURSIVE ids(n) AS (
    VALUES (1)
    UNION ALL
    SELECT n + 1 FROM ids WHERE n < 250
)
INSERT INTO restaurant (restaurant_id, name, borough)
SELECT n, printf('Demo Restaurant %03d', n),
    CASE n % 5
        WHEN 0 THEN 'Bronx'
        WHEN 1 THEN 'Brooklyn'
        WHEN 2 THEN 'Manhattan'
        WHEN 3 THEN 'Queens'
        ELSE 'Staten Island'
    END
FROM ids;

WITH RECURSIVE rounds(n) AS (
    VALUES (0)
    UNION ALL
    SELECT n + 1 FROM rounds WHERE n < 7
)
INSERT INTO inspection (inspection_id, restaurant_id, inspected_on, score)
SELECT (r.restaurant_id - 1) * 8 + n + 1, r.restaurant_id,
    date('2024-01-01', printf('+%d days', r.restaurant_id % 65 + n * 95)),
    (r.restaurant_id * 13 + n * 17 + (r.restaurant_id % 7) * n) % 47
FROM restaurant AS r
CROSS JOIN rounds;

INSERT INTO violation_type (code, category, critical)
VALUES ('DEMO-01', 'Temperature control', 1),
       ('DEMO-02', 'Pest evidence', 1),
       ('DEMO-03', 'Sanitation', 1),
       ('DEMO-04', 'Documentation', 0),
       ('DEMO-05', 'Waste handling', 0),
       ('DEMO-06', 'Pest evidence', 0);

INSERT INTO inspection_violation (inspection_id, code)
SELECT inspection_id, 'DEMO-01' FROM inspection WHERE score >= 24
UNION ALL
SELECT inspection_id, 'DEMO-02' FROM inspection WHERE score % 7 IN (0, 1)
UNION ALL
SELECT inspection_id, 'DEMO-03' FROM inspection WHERE score % 13 = 0
UNION ALL
SELECT inspection_id, 'DEMO-04' FROM inspection WHERE score % 4 = 0
UNION ALL
SELECT inspection_id, 'DEMO-05' FROM inspection WHERE score % 6 = 0
UNION ALL
SELECT inspection_id, 'DEMO-06' FROM inspection WHERE score % 9 = 0;

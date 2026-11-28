-- One row per borough and observed month. Count each inspection once.
WITH inspection_flags AS (
    SELECT i.inspection_id, r.borough, substr(i.inspected_on, 1, 7) AS month,
        MAX(COALESCE(v.critical, 0)) AS has_critical
    FROM inspection AS i
    JOIN restaurant AS r ON r.restaurant_id = i.restaurant_id
    LEFT JOIN inspection_violation AS iv ON iv.inspection_id = i.inspection_id
    LEFT JOIN violation_type AS v ON v.code = iv.code
    GROUP BY i.inspection_id, r.borough, substr(i.inspected_on, 1, 7)
)
SELECT borough, month, COUNT(*) AS inspections,
    SUM(has_critical) AS inspections_with_critical,
    ROUND(100.0 * SUM(has_critical) / COUNT(*), 2) AS critical_rate_pct
FROM inspection_flags
GROUP BY borough, month
ORDER BY month, borough;

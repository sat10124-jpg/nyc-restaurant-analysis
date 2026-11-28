-- Compare an inspection with the immediately preceding inspection at that restaurant.
WITH ordered_inspections AS (
    SELECT inspection_id, restaurant_id, inspected_on,
        LAG(inspection_id) OVER (
            PARTITION BY restaurant_id ORDER BY inspected_on, inspection_id
        ) AS previous_id
    FROM inspection
),
inspection_categories AS (
    SELECT DISTINCT iv.inspection_id, v.category
    FROM inspection_violation AS iv
    JOIN violation_type AS v ON v.code = iv.code
)
SELECT r.borough, r.name, i.inspected_on, i.inspection_id,
    i.previous_id AS previous_inspection_id, current.category
FROM ordered_inspections AS i
JOIN restaurant AS r ON r.restaurant_id = i.restaurant_id
JOIN inspection_categories AS current ON current.inspection_id = i.inspection_id
JOIN inspection_categories AS previous
    ON previous.inspection_id = i.previous_id AND previous.category = current.category
ORDER BY i.inspected_on, i.inspection_id, current.category;

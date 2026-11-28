-- Rank the largest score increases across each restaurant's two latest visits.
WITH visits AS (
    SELECT inspection_id, restaurant_id, inspected_on, score,
        ROW_NUMBER() OVER (
            PARTITION BY restaurant_id ORDER BY inspected_on DESC, inspection_id DESC
        ) AS visit_number,
        LEAD(score) OVER (
            PARTITION BY restaurant_id ORDER BY inspected_on DESC, inspection_id DESC
        ) AS previous_score
    FROM inspection
),
ranked AS (
    SELECT r.borough, r.name, r.restaurant_id, v.inspected_on, v.score,
        v.previous_score, v.score - v.previous_score AS score_increase,
        DENSE_RANK() OVER (
            PARTITION BY r.borough ORDER BY (v.score - v.previous_score) DESC
        ) AS borough_rank
    FROM visits AS v
    JOIN restaurant AS r ON r.restaurant_id = v.restaurant_id
    WHERE v.visit_number = 1 AND v.score > v.previous_score
)
SELECT borough, borough_rank, restaurant_id, name, inspected_on,
    previous_score, score, score_increase
FROM ranked
WHERE borough_rank <= 3
ORDER BY borough, borough_rank, restaurant_id;

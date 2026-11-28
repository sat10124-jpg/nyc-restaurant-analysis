# Restaurant Inspection Analytics in SQL

This SQLite project answers three operational questions about restaurant inspections. It uses a reproducible demo dataset of 250 fictional restaurants and 2,000 inspections across five boroughs. The borough names are geographic labels. The inspection dates, scores, codes, and report results are synthetic.

## Run the reports

From the root of the repository, use Python 3 with SQLite 3.25 or later. There are no third-party Python dependencies or downloads. Each run creates a fresh in-memory database and writes CSV to standard output.

```sh
python3 sql-inspection-analytics/run.py monthly_borough_rates
python3 sql-inspection-analytics/run.py repeat_violations
python3 sql-inspection-analytics/run.py score_changes > score_changes.csv
```

## Reports

| Report | Question | SQL used |
| --- | --- | --- |
| [Monthly borough rates](reports/monthly_borough_rates.sql) | What share of visits had at least one critical violation? | Left joins preserve clean inspections. A CTE reduces multiple violation rows to one flag per inspection before aggregation. |
| [Repeat violations](reports/repeat_violations.sql) | Which categories appear on two consecutive visits? | `LAG` identifies the previous inspection. A join on category finds overlaps after deduplication. |
| [Score changes](reports/score_changes.sql) | Which restaurants had the largest increase in inspection score on their latest visit? | `ROW_NUMBER` and `LEAD` compare the last two visits. `DENSE_RANK` returns the top three distinct increases per borough and keeps ties. |

For example, the monthly report returns 27 simulated Bronx inspections in January 2024, of which 18 had at least one critical violation (66.67%).

## Data model

`restaurant` has many `inspection` records. The `inspection_violation` junction table connects those inspections to `violation_type`. Read [schema.sql](schema.sql) for keys, constraints, and the index used by restaurant and visit date. [seed.sql](seed.sql) generates the demo data entirely in SQL.

Inspection ID breaks same-day ties consistently. Repeat violations are defined at the category level. The monthly report includes months with at least one recorded inspection in a borough.

## Try a change

Add a denominator to the repeat-violations report. For each borough, calculate the percentage of inspections with at least one repeat category among inspections that had a previous visit. First decide how to keep an inspection with several repeat categories from counting more than once.

The initial SQL implementation was created with Codex as an extension to the repository's existing Python analysis.

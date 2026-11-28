# NYC Restaurant Health Inspection Analysis 

## SQL inspection analytics

The [SQLite project](sql-inspection-analytics/) includes a relational schema, reproducible demo data, and three reports for monthly critical-violation rates, repeat violations, and score changes. Run the reports with Python's standard library. The SQL demo uses synthetic data.

# Project OVerview 
This Project analyzes the NYC Open Data DOHMH Restaurant Inspection Results to uncover trends in health violations across the five boroughs with a  specific focus on  identifying pest-related compliance patterns 

# Key Insights 
* While Manhattan has the highest gross number of critical health violations due to restaurant density, **Queens exhibits a higher percentage of pest-related violations (34.54%)** compared to Manhattan (32.76%).
* Text parsing reveals that pest control (mice,flies,rats) and sanitation constitute the most frequent categoriesfor critical flags across NYC kitchens

## Tools used

* **Python** 
* **Pandas**
* **Matplotlib & Seaborn** (Data Visualizaiton)

## How to Run

1. Download the raw data from NYC OPen Data 
2. Run `python analysis.py` to generate the terminal summary and the Seaborn visualization chart

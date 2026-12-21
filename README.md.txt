# Superstore Sales Analysis (SQL)

Sample analysis project using the public "Sample - Superstore" dataset
(US office-supply retailer, 2014-2017, ~10K order lines).

**Business question:** Why are some regions and products less profitable, and what changes can be made to increase profitability.

## Key findings
- Orders with discounts above 20% lose money company-wide.
- Central has the highest average discount and the lowest profit margin; West has the lowest discount and the highest margin.
- West rarely discounts deeply (no 21-40% discounts), which helps explain its profit lead.
- Texas and Illinois drive most losses: 80% discounts on binders and appliances, 60% on furnishings.
- Binders and machines are profitable company-wide; their losses come from deep discounts in a few states.

## Recommendation
Keep discounts at 20% or less, as West does, especially in Texas and Illinois.

## Tools
PostgreSQL, VS Code

## Project structure
- `sql/01-07` - load the data and run data-quality checks (missing values, duplicates, consistency, value ranges, dates)
- `sql/10_stg_superstore.sql` - clean staging table (fixed ZIP codes and a city mismatch)
- `sql/20_region_performance.sql` - profit by region, state and sub-category
- `sql/21_discount_impact.sql` - how discount levels affect profit

## Data
Download the CSV from https://www.kaggle.com/datasets/vivek468/superstore-dataset-final and place it in `data/raw/`.

## Next
Power BI dashboard (in progress).
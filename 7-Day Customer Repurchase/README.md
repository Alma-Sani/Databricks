# 7-Day Customer Repurchase Analysis

**296 of 300 eligible customers purchased again within seven days (98.67%).** The four remaining eligible customers made a second recorded purchase after the seven-day deadline.

## Business question

What share of customers with a full seven-day observation window made a second purchase within seven days of their first recorded purchase?

| Metric | Result |
| --- | ---: |
| Eligible customers | 300 |
| Customers who repurchased within seven days | 296 |
| Seven-day repeat purchase rate | 98.67% |

## Data and method

This project uses the Databricks sample table `samples.bakehouse.sales_transactions`. The observed timestamps run from May 1 to May 17, 2024 (UTC). The short observation period supports a seven-day analysis.

1. Check for repeated non-null transaction IDs. The duplicate check returned no rows. Use transaction IDs to identify purchases and quantity to describe units per purchase.
2. Exclude rows with missing customer IDs, transaction IDs or timestamps. Rank each customer's transactions by timestamp and use the transaction ID to break ties.
3. Extract each customer's first and second recorded purchase timestamps. Keep customers with a missing second purchase.
4. Use the latest timestamp in the table as the observation cutoff. Include customers only when the full seven-day window ends on or before that cutoff.
5. Divide the number of eligible customers with a second purchase on or before the deadline by the total number of eligible customers. Multiply by 100 and round to two decimals.
6. Run a separate validation query and inspect each eligible customer outside the numerator. The four results matched the difference between the two dashboard counts.

The metric uses the first purchase observed in the sample. Purchase history before the sample period is unknown. The rate describes this sample and observation window.

## Dashboard

![Dashboard showing a 98.67% repeat purchase rate, 300 eligible customers, and 296 repeat customers](dashboard.webp)

The Overview page shows the rate, the eligible customer count and the repeat customer count. The dashboard also supports questions through Genie. The [dashboard export](dashboard.lvdash.json) can be imported into a Databricks workspace with access to the sample table.

## Reproduce the analysis

1. Open Databricks SQL Editor and connect to a SQL warehouse with access to the sample table.
2. Run [the metric query](sql/repeat_purchase_rate.sql) and check that it returns one summary row.
3. Run [the validation query](sql/validation.sql) and compare the second-purchase timestamps with their deadlines.
4. Use the metric query as a dashboard dataset. Create three Counter cards using the three output fields. Display the rate on its existing 0–100 scale.

Both SQL files come from the datasets in the exported dashboard. The figures above were observed in Databricks. See [the prompt notes](prompts.md) for examples of how Genie helped draft and revise the SQL.

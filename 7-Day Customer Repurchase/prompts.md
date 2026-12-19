# Genie Prompt Notes

These examples document the prompt workflow used to develop and check the analysis.

## 1. Find the first two purchases

> Use the table samples.bakehouse.sales_transactions. Use customerID to identify customers, transactionID to identify transactions, and dateTime as the purchase timestamp. Exclude rows with a missing value in any of these three columns. Order each customer's transactions by dateTime, then by transactionID if timestamps match. Return one row per customer with customerID, first_purchase, and second_purchase. Keep customers with only one recorded transaction and leave their second_purchase as NULL.

## 2. Correct the output fields

> In the final SELECT, replace the transactionID value used to calculate first_purchase and second_purchase with dateTime. Keep the existing purchase ordering and filters. Return the complete revised query.

The first generated result contained transaction IDs in the purchase columns. The revision specifies the source field for the output and preserves the transaction ID as a tie-breaker.

## 3. Calculate the overall rate

> Remove the preview limit. Use the latest dateTime in the full table as the observation cutoff. Include only customers with seven full days of follow-up. Count a second purchase on or before the seven-day deadline as a repeat. Keep eligible customers without a second purchase in the denominator. Return eligible_customers, repeat_customers_within_7_days, and repeat_rate_pct.

## 4. Validate the remaining customers

> Create a separate query showing eligible customers whose second purchase is missing or strictly after the seven-day deadline. Return customerID, first_purchase, second_purchase, seven_day_deadline, and reason. Sort by customerID.

The validation query returned four rows. Each second purchase timestamp was later than the corresponding deadline.

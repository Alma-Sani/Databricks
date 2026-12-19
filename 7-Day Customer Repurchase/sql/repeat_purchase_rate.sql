WITH 
ordered_transactions AS (
  SELECT
    customerID,
    transactionID,
    dateTime,
    ROW_NUMBER() OVER (
      PARTITION BY customerID ORDER BY dateTime ASC, transactionID ASC
    ) AS purchase_number
  FROM samples.bakehouse.sales_transactions
  WHERE customerID IS NOT NULL
    AND dateTime IS NOT NULL
    AND transactionID IS NOT NULL
),
customer_purchases AS (
  SELECT
    customerID,
    MAX(CASE WHEN purchase_number = 1 THEN dateTime END) AS first_purchase,
    MAX(CASE WHEN purchase_number = 2 THEN dateTime END) AS second_purchase
  FROM ordered_transactions
  GROUP BY customerID
),
observation_end AS (
  SELECT MAX(dateTime) AS max_datetime FROM samples.bakehouse.sales_transactions
),
eligible_customers AS (
  SELECT
    cp.customerID,
    cp.first_purchase,
    cp.second_purchase,
    oe.max_datetime
  FROM customer_purchases cp
  CROSS JOIN observation_end oe
  WHERE cp.first_purchase <= oe.max_datetime - INTERVAL 7 DAYS
)
SELECT
  COUNT(*) AS eligible_customers,
  SUM(CASE WHEN second_purchase IS NOT NULL AND second_purchase <= first_purchase + INTERVAL 7 DAYS THEN 1 ELSE 0 END) AS repeat_customers_within_7_days,
  CASE WHEN COUNT(*) = 0 THEN NULL 
       ELSE ROUND(100.0 * SUM(CASE WHEN second_purchase IS NOT NULL AND second_purchase <= first_purchase + INTERVAL 7 DAYS THEN 1 ELSE 0 END) / COUNT(*), 2)
  END AS repeat_rate_pct
FROM eligible_customers;
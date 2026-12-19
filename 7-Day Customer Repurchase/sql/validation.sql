WITH valid_transactions AS (
    SELECT
        customerID,
        transactionID,
        dateTime
    FROM samples.bakehouse.sales_transactions
    WHERE customerID IS NOT NULL AND transactionID IS NOT NULL AND dateTime IS NOT NULL
),
latest_observation_end AS (
    SELECT MAX(dateTime) AS observation_end
    FROM valid_transactions
),
purchase_ranks AS (
    SELECT
        customerID,
        dateTime,
        transactionID,
        ROW_NUMBER() OVER (PARTITION BY customerID ORDER BY dateTime ASC, transactionID ASC) AS rn
    FROM valid_transactions
),
purchases AS (
    SELECT
        pr.customerID,
        MIN(CASE WHEN pr.rn = 1 THEN pr.dateTime END) AS first_purchase,
        MIN(CASE WHEN pr.rn = 2 THEN pr.dateTime END) AS second_purchase,
        MIN(CASE WHEN pr.rn = 2 THEN pr.transactionID END) AS second_transactionID,
        MIN(CASE WHEN pr.rn = 1 THEN pr.transactionID END) AS first_transactionID
    FROM purchase_ranks pr
    GROUP BY pr.customerID
),
purchases_with_deadline AS (
    SELECT
        p.customerID,
        p.first_purchase,
        p.second_purchase,
        DATEADD(day, 7, p.first_purchase) AS seven_day_deadline,
        lo.observation_end
    FROM purchases p
    CROSS JOIN latest_observation_end lo
),
eligible_customers AS (
    SELECT
        customerID,
        first_purchase,
        second_purchase,
        seven_day_deadline
    FROM purchases_with_deadline
    WHERE seven_day_deadline <= observation_end
)
SELECT
    ec.customerID,
    ec.first_purchase,
    ec.second_purchase,
    ec.seven_day_deadline,
    CASE
        WHEN ec.second_purchase IS NULL THEN 'No second purchase recorded'
        ELSE 'Second purchase after the 7-day deadline'
    END AS reason
FROM eligible_customers ec
WHERE
    ec.second_purchase IS NULL
    OR ec.second_purchase > ec.seven_day_deadline
ORDER BY ec.customerID;

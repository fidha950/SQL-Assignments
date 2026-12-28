USE funds;

-- 1. View data
SELECT * FROM fraudtrain; 


-- 2. Total records
SELECT COUNT(*) AS Total_Rows
FROM fraudtrain;


-- 3. Minimum and Maximum transaction amount
SELECT
    MIN(amt) AS Minimum_Amount,
    MAX(amt) AS Maximum_Amount
FROM fraudtrain;



-- 4. Average transaction amount
SELECT
    AVG(amt) AS Average_Amount
FROM fraudtrain;



-- 5. Check duplicate transactions
SELECT
    trans_num,
    COUNT(*) AS Duplicate_Count
FROM fraudtrain
GROUP BY trans_num
HAVING COUNT(*) > 1;



-- 6. Check negative amounts
SELECT *
FROM fraudtrain
WHERE amt < 0;



-- 7. Fraud transactions
SELECT
    COUNT(*) AS Fraud_Transactions
FROM fraudtrain
WHERE is_fraud = 1;


-- 8. Normal transactions
SELECT
    COUNT(*) AS Normal_Transactions
FROM fraudtrain
WHERE is_fraud = 0;



-- 9. Fraud percentage
SELECT
    ROUND(
        SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Fraud_Percentage
FROM fraudtrain;



-- 10. Check NULL values
SELECT
    SUM(CASE WHEN trans_date_trans_time IS NULL THEN 1 ELSE 0 END) AS trans_date_null,
    SUM(CASE WHEN cc_num IS NULL THEN 1 ELSE 0 END) AS cc_num_null,
    SUM(CASE WHEN merchant IS NULL THEN 1 ELSE 0 END) AS merchant_null,
    SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS category_null,
    SUM(CASE WHEN amt IS NULL THEN 1 ELSE 0 END) AS amt_null,
    SUM(CASE WHEN first IS NULL THEN 1 ELSE 0 END) AS first_null,
    SUM(CASE WHEN last IS NULL THEN 1 ELSE 0 END) AS last_null,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS gender_null,
    SUM(CASE WHEN street IS NULL THEN 1 ELSE 0 END) AS street_null,
    SUM(CASE WHEN city IS NULL THEN 1 ELSE 0 END) AS city_null,
    SUM(CASE WHEN state IS NULL THEN 1 ELSE 0 END) AS state_null,
    SUM(CASE WHEN zip IS NULL THEN 1 ELSE 0 END) AS zip_null,
    SUM(CASE WHEN lat IS NULL THEN 1 ELSE 0 END) AS lat_null,
    SUM(CASE WHEN `long` IS NULL THEN 1 ELSE 0 END) AS long_null,
    SUM(CASE WHEN city_pop IS NULL THEN 1 ELSE 0 END) AS city_pop_null,
    SUM(CASE WHEN job IS NULL THEN 1 ELSE 0 END) AS job_null,
    SUM(CASE WHEN dob IS NULL THEN 1 ELSE 0 END) AS dob_null,
    SUM(CASE WHEN trans_num IS NULL THEN 1 ELSE 0 END) AS trans_num_null,
    SUM(CASE WHEN unix_time IS NULL THEN 1 ELSE 0 END) AS unix_time_null,
    SUM(CASE WHEN merch_lat IS NULL THEN 1 ELSE 0 END) AS merch_lat_null,
    SUM(CASE WHEN merch_long IS NULL THEN 1 ELSE 0 END) AS merch_long_null,
    SUM(CASE WHEN is_fraud IS NULL THEN 1 ELSE 0 END) AS is_fraud_null
FROM fraudtrain;


-- 11. Create backup
CREATE TABLE fraudtrain_backup AS
SELECT *
FROM fraudtrain;


-- 12. Remove exact duplicate rows
insert into fraudtrain_cleaned select distinct * from fraudtrain;


-- 13. Compare original and cleaned rows
SELECT COUNT(*) AS Original_Rows
FROM fraudtrain;

SELECT COUNT(*) AS Cleaned_Rows
FROM fraudtrain_cleaned;


-- 14. Check negative amounts after cleaning
SELECT *
FROM fraudtrain_cleaned
WHERE amt < 0;


-- 15. Check latitude
SELECT *
FROM fraudtrain_cleaned
WHERE lat < -90
   OR lat > 90;


-- 16. Check longitude
SELECT *
FROM fraudtrain_cleaned
WHERE `long` < -180
   OR `long` > 180;


-- 17. Check merchant latitude/longitude
SELECT *
FROM fraudtrain_cleaned
WHERE merch_lat < -90
   OR merch_lat > 90
   OR merch_long < -180
   OR merch_long > 180;



-- 18. Fraud vs Normal
SELECT
    is_fraud,
    COUNT(*) AS Total
FROM fraudtrain_cleaned
GROUP BY is_fraud;



-- 19. Fraud percentage after cleaning
SELECT
    ROUND(
        SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Fraud_Percentage
FROM fraudtrain_cleaned;



-- 20. Fraud by category
SELECT
    category,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS Fraud_Transactions
FROM fraudtrain_cleaned
GROUP BY category
ORDER BY Fraud_Transactions DESC;  


-- 21. Average transaction amount - Fraud vs Normal
SELECT
    is_fraud,
    COUNT(*) AS Total_Transactions,
    ROUND(AVG(amt), 2) AS Average_Amount
FROM fraudtrain_cleaned
GROUP BY is_fraud;


-- 22. Fraud by category
SELECT
    category,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
    ROUND(
        SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Fraud_Rate
FROM fraudtrain_cleaned
GROUP BY category
ORDER BY Fraud_Rate DESC;


-- 23. Fraud by gender
SELECT
    gender,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS Fraud_Transactions
FROM fraudtrain_cleaned
GROUP BY gender;


-- 24. Fraud by state - Top 10
SELECT
    state,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS Fraud_Transactions
FROM fraudtrain_cleaned
GROUP BY state
ORDER BY Fraud_Transactions DESC
LIMIT 10;


-- 25. Top 10 merchants with most fraud
SELECT
    merchant,
    COUNT(*) AS Fraud_Transactions
FROM fraudtrain_cleaned
WHERE is_fraud = 1
GROUP BY merchant
ORDER BY Fraud_Transactions DESC
LIMIT 10;


-- 26. Fraud by job - Top 10
SELECT
    job,
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS Fraud_Transactions
FROM fraudtrain_cleaned
GROUP BY job
ORDER BY Fraud_Transactions DESC
LIMIT 10;


-- 27. Highest transaction amounts
SELECT
    trans_num,
    merchant,
    category,
    amt,
    is_fraud
FROM fraudtrain_cleaned
ORDER BY amt DESC
LIMIT 10;


-- 28. High-value fraud transactions
SELECT
    trans_num,
    merchant,
    category,
    amt,
    is_fraud
FROM fraudtrain_cleaned
WHERE is_fraud = 1
ORDER BY amt DESC
LIMIT 10;


-- 29. Fraud by transaction category
SELECT
    category,
    COUNT(*) AS Fraud_Transactions
FROM fraudtrain_cleaned
WHERE is_fraud = 1
GROUP BY category
ORDER BY Fraud_Transactions DESC;


-- 30. Final fraud summary
SELECT
    COUNT(*) AS Total_Transactions,
    SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) AS Fraud_Transactions,
    SUM(CASE WHEN is_fraud = 0 THEN 1 ELSE 0 END) AS Normal_Transactions,
    ROUND(
        SUM(CASE WHEN is_fraud = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS Fraud_Percentage,
    ROUND(AVG(amt), 2) AS Average_Transaction_Amount,
    ROUND(MAX(amt), 2) AS Maximum_Transaction_Amount
FROM fraudtrain_cleaned;





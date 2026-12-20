SELECT * FROM customer_default.creditcard_clients;

SELECT COUNT(*)
FROM creditcard_clients;

SELECT COUNT(*) AS `Columns after cleaning and feature engineering`
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'customer_default'
AND TABLE_NAME = 'creditcard_clients' ;


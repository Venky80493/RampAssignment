/* Using this dataset, show the SQL query to find the rolling 3 day average transaction amount for each day in January 2021. */

WITH aggregated_transactions AS (
  SELECT 
	CAST(transaction_time AS DATE) AS transaction_day,
	SUM(transaction_amount) AS transaction_amount
FROM
	transactions
GROUP BY 1
)
SELECT 
	transaction_day,
	transaction_amount,
	-- Calculating rolling average using window function
	AVG(transaction_amount) OVER (ORDER BY transaction_day ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS rolling_avg
FROM
	aggregated_transactions

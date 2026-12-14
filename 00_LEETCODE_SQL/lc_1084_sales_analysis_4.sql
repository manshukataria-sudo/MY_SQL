# Write your MySQL query statement below

-- https://leetcode.com/problems/sales-analysis-iii/


WITH cte AS (
    SELECT product_id FROM Sales
    GROUP BY product_id
    HAVING MAX(sale_date) <= "2019-03-31" AND MIN(sale_date) >= "2019-01-01"
)
SELECT t1.product_id, t1.product_name FROM Product t1
INNER JOIN cte
ON t1.product_id = cte.product_id;
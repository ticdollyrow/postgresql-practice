/*
Top delivered products

Calculates the 10 most popular products
based on delivered orders for September 2022.

Techniques:
- CTE
- UNNEST()
- DISTINCT
- Aggregation
- JOIN
*/

WITH september_orders AS(
SELECT order_id
FROM courier_actions
WHERE action = 'deliver_order'
AND time::date BETWEEN '2022-09-01' AND '2022-09-30'
),
september_products AS (
SELECT UNNEST(product_ids) AS product_id, COUNT(DISTINCT s.order_id) AS product_count
FROM orders AS o
JOIN september_orders AS s ON s.order_id = o.order_id
GROUP BY product_id
)

SELECT name, product_count AS times_purchased
FROM products AS p 
JOIN september_products AS s ON s.product_id = p.product_id
ORDER BY times_purchased DESC
LIMIT 10
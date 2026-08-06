/* Customer order analytics

Calculates:

- total number of orders
- average basket size
- total revenue
- average order value
- minimum order value
- maximum order value

Techniques:
- Common Table Expressions (CTE)
- UNNEST()
- Aggregation
- LEFT JOIN
- Filtering cancelled orders
*/

WITH orders_detail AS (
SELECT order_id, unnest(product_ids) AS  product_id
FROM orders
),

orders_info AS ( 
SELECT order_id, COUNT(d.product_id) AS products_count, SUM(price) AS order_price
FROM orders_detail AS d
LEFT JOIN products ON products.product_id = d.product_id
GROUP BY order_id
)

SELECT u.user_id, COUNT(u.order_id) AS orders_count, ROUND(AVG(products_count) ,2) AS avg_order_size,
       SUM(order_price) AS sum_order_value, ROUND(AVG(order_price),2 ) AS avg_order_value,
       MIN(order_price) AS min_order_value, MAX(order_price) AS max_order_value
FROM user_actions AS u
LEFT JOIN orders_info AS o ON o.order_id = u.order_id
WHERE u.order_id NOT IN ( SELECT order_id FROM user_actions WHERE action = 'cancel_order' )
GROUP BY u.user_id
ORDER BY u.user_id
LIMIT 1000

/*
Finds product pairs that occur together in orders.
*/

WITH list_of_products AS(
SELECT order_id, UNNEST(product_ids) AS product_id
FROM orders 
WHERE order_id NOT IN ( SELECT order_id FROM user_actions WHERE action = 'cancel_order' )
),

list_of_products_name AS(
SELECT lp.order_id, name 
FROM list_of_products AS lp 
JOIN products ON products.product_id = lp.product_id
/*ORDER BY lp.order_id, name   */
),

product_pairs AS (
SELECT DISTINCT q1.order_id,
CASE 
WHEN q1.name > q2.name THEN array_cat(ARRAY[q2.name], ARRAY[q1.name]) 
WHEN q1.name < q2.name THEN array_cat(ARRAY[q1.name], ARRAY[q2.name]) 
END AS pair
FROM list_of_products_name AS q1 
JOIN list_of_products_name AS q2 ON q1.order_id = q2.order_id 
                          AND q1.name <> q2.name
)

SELECT pair, COUNT(*) AS count_pair
FROM product_pairs
GROUP BY pair 
ORDER BY count_pair DESC , pair



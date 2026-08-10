/*
Largest orders analysis

Finds orders with the maximum number of products
and returns user and courier information.

*/

WITH orders_with_max_products AS (
SELECT order_id
FROM orders
WHERE array_length(product_ids, 1) = (SELECT MAX(array_length(product_ids, 1)) FROM orders )
),

last_date AS ( 
SELECT MAX(time) AS max_date FROM user_actions 
)

SELECT DISTINCT mp.order_id,
ua.user_id, EXTRACT( YEAR FROM AGE(ld.max_date, users.birth_date))::int AS user_age,
ca.courier_id, EXTRACT( YEAR FROM AGE(ld.max_date, couriers.birth_date))::int AS courier_age
FROM orders_with_max_products AS mp
LEFT JOIN courier_actions AS ca ON ca.order_id = mp.order_id
                                AND action = 'deliver_order'
LEFT JOIN couriers ON couriers.courier_id = ca.courier_id 
LEFT JOIN user_actions AS ua ON ua.order_id = mp.order_id 
LEFT JOIN users ON users.user_id = ua.user_id 
CROSS JOIN last_date AS ld
ORDER BY mp.order_id

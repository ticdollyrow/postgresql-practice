/*
array_agg() — агрегирующая функция, которая собирает значения
столбца в один массив (ARRAY).

array_agg() можно рассматривать как операцию, обратную unnest():
- unnest() — разворачивает массив в отдельные строки;
- array_agg() — собирает значения строк обратно в массив.

Синтаксис:

SELECT column_1,
       array_agg(column_2) AS new_array
FROM table
GROUP BY column_1
*/

WITH list_of_products AS(
SELECT order_id, unnest(product_ids) AS product_id
FROM orders
)

SELECT order_id, array_agg(name) AS product_names
FROM list_of_products AS list
JOIN products AS p ON p.product_id = list.product_id
GROUP BY order_id
LIMIT 1000
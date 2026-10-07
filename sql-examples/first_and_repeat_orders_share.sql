-- Расчет доли первых и повторных заказов по дням (Window Functions)

with order_type as (SELECT time::date as date,
                           case when time = min(time) OVER(PARTITION BY user_id) then 'Первый'
                                else 'Повторный' end as order_type
                    FROM   user_actions
                    WHERE  order_id not in (SELECT order_id
                                            FROM   user_actions
                                            WHERE  action = 'cancel_order'))
SELECT date,
       order_type,
       count(order_type) as orders_count,
       round(count(order_type)*1.0 / sum(count(order_type)) OVER(PARTITION BY date),
             2) as orders_share
FROM   order_type
GROUP BY date, order_type
ORDER BY date, order_type
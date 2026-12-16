# Write your MySQL query statement below
select customer_number
from
(
    select
        customer_number,
        count(order_number) as num_orders
    from orders
    group by customer_number
    order by num_orders desc
) as orders_per_customer
limit 1
;
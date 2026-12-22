# Write your MySQL query statement below
select
    p.product_id,
    product_name
from product as p
    inner join sales as s
        on p.product_id = s.product_id
group by 1, 2
having
    min(sale_date) between '2019-01-01' and '2019-03-31' and
    max(sale_date) between '2019-01-01' and '2019-03-31'
;
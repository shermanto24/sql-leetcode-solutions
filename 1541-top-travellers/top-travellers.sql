# Write your MySQL query statement below
select
    name,
    sum(coalesce(distance, 0)) as travelled_distance
from users as u
    left join rides as r
        on u.id = r.user_id
group by
    r.user_id,
    name
order by
    travelled_distance desc,
    name asc
;
# Write your MySQL query statement below
select
    name,
    sum(amount) as balance
from transactions as t
    inner join users as u
        on t.account = u.account
group by t.account
having balance > 10000
;
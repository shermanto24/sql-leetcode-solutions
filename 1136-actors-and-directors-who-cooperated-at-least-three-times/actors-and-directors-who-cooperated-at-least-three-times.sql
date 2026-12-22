# Write your MySQL query statement below
with counts as
(
    select
        actor_id,
        director_id,
        count(*) as times_cooperated
    from actordirector
    group by 1, 2
)
select
    actor_id,
    director_id
from counts
where times_cooperated >= 3
;
# Write your MySQL query statement below
with scores_asc as
(
    select
        student_id,
        subject,
        score,
        exam_date,
        row_number() over (partition by student_id, subject order by exam_date asc) as rn
    from scores
),
scores_desc as
(
    select
        student_id,
        subject,
        score,
        exam_date,
        row_number() over (partition by student_id, subject order by exam_date desc) as rn
    from scores
)
select
    a.student_id,
    a.subject,
    a.score as first_score,
    d.score as latest_score
from scores_asc as a
    inner join scores_desc as d
        on a.student_id = d.student_id
        and a.subject = d.subject
where
    a.rn = 1 and
    d.rn = 1 and
    d.score > a.score
;
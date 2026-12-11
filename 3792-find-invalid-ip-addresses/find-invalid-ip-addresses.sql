# Write your MySQL query statement below
with recursive other_cases as
(
    select log_id, ip
    from logs
    where
        -- Contains leading zeros
        ip regexp '.*\\.0[0-9]+.*' or
        -- Does not have four octets (three dot separators)
        char_length(ip) - char_length(replace(ip, '.', '')) != 3
),
octets as
(
    -- Anchor member: start with first octet
    select
        log_id,
        ip as full_ip,
        replace(regexp_substr(ip, '[0-9]+\\.*'), '.', '') as curr_octet,
        substr(regexp_substr(ip, '\\..*'), 2) as rest_of_ip,
        cast(regexp_substr(ip, '[0-9]+\\.*') as unsigned) <= 255 as is_valid
    from logs

    union all

    -- Recursive member: get next octet
    select
        log_id,
        full_ip,
        replace(regexp_substr(rest_of_ip, '[0-9]+\\.*'), '.', '') as curr_octet,
        if(
            -- If already invalid or there are no more periods
            is_valid = 0 or instr(rest_of_ip, '.') = 0,
                '',
            -- Else
            substr(regexp_substr(rest_of_ip, '\\..*'), 2)
        ) as rest_of_ip,
        cast(regexp_substr(rest_of_ip, '[0-9]+\\.*') as unsigned) <= 255 as is_valid
    from octets
    where rest_of_ip != ''
)

select
    full_ip as ip,
    count(log_id) as invalid_count
from octets
where is_valid = 0
group by ip

union

select
    ip,
    count(log_id) as invalid_count
from other_cases
group by ip
order by
    invalid_count desc,
    ip desc
;
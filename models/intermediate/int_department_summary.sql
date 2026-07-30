with staged as (
    select * from {{ ref('stg_employees') }}
)

select
    department,
    count(employee_id) as total_employees,
    avg(salary) as average_salary,
    max(salary) as maximum_salary,
    min(salary) as minimum_salary
from staged
group by department
select
    employee_id,
    department,
    salary,
    case
        when salary < 60000 then 'Low'
        when salary between 60000 and 80000 then 'Medium'
        else 'High'
    end as salary_band
from {{ ref('stg_employees') }}
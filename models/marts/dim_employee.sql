select
    employee_id,
    employee_name,
    department,
    hire_date
from {{ ref('stg_employees') }}
with source as (
    select * from {{ source('raw', 'employee_seed') }}
),

cleaned as (
    select
        employee_id,
        {{ standardize_name('employee_name') }} as employee_name,
        initcap(trim(department)) as department,
        salary,
        try_to_date(hire_date) as hire_date
    from source
    where employee_id is not null
      and employee_name is not null
)

select * from cleaned
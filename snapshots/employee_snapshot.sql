{% snapshot employee_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='employee_id',
        strategy='check',
        check_cols=['salary', 'department', 'employee_name']
    )
}}

select * from {{ source('raw', 'employee_seed') }}

{% endsnapshot %}
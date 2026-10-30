
{% snapshot employee_snapshot %}

{{
    config(
        target_schema = 'MYSCHEMA',
        unique_key = 'ID',
        strategy = 'timestamp',
        updated_at = 'LOADED_AT'
    )
}}

SELECT *
FROM {{ source('employee_source', 'EMPLOYEE') }}

{% endsnapshot %}



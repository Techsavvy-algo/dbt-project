--creating the incremental materializations-----


{{ config(
    materialized = 'incremental',
    unique_key = 'ID'
) }}

SELECT *
FROM {{ source('employee_source', 'EMPLOYEE') }}

{% if is_incremental() %}
WHERE ID NOT IN (
    SELECT ID
    FROM {{ this }}
)
{% endif %}


SELECT
    e.ID,
    e.DEPARTMENT_ID,
    d.DEPARTMENT_NAME,
    e.EMPLOYMENT_STATUS
FROM {{ ref('stg_employee') }} AS e
LEFT JOIN {{ ref('stg_department') }} AS d
    ON e.DEPARTMENT_ID = d.DEPARTMENT_ID

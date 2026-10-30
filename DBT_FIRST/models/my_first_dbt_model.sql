{{ config(materialized='table') }}

// this is the common table expression ----- a temporary table 
  with source_data as (
      select 1 as id
      union all
      select null as id
  )
// ir returns the values
  select *
  from source_data
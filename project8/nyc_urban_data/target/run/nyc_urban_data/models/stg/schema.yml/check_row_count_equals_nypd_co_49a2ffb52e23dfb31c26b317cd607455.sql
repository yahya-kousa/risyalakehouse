
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
        select
            row_count
        from (
            select
                count(*) AS row_count
            from `risyalakehouse`.`dbt_nyc_urban_data_stg`.`nypd_complaints_historic`
        )
        where row_count <> ( select count(*) from `risyalakehouse`.`nyc_urban_data_raw`.`nypd_complaints_historic` )

  
  
      
    ) dbt_internal_test
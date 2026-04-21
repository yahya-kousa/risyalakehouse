
        select
            row_count
        from (
            select
                count(*) AS row_count
            from `risyalakehouse`.`dbt_nyc_urban_data_stg`.`demographics`
        )
        where row_count <> ( select count(*) from `risyalakehouse`.`nyc_urban_data_raw`.`demographics` )

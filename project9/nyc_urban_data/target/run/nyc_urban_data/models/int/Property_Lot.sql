
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Property_Lot`
      
    
    

    
    OPTIONS()
    as (
      with land_use as (
    select *
    from `risyalakehouse`.`dbt_nyc_urban_data_stg`.`land_use`  
)

select
    t1.bbl,

    case
        when t1.borough = 'MN' then '1'
        when t1.borough = 'BX' then '2'
        when t1.borough = 'BK' then '3'
        when t1.borough = 'QN' then '4'
        when t1.borough = 'SI' then '5'
        else null
    end as borough_code,

    cast(t1.council_district as string) as council_district,
    cast(t1.bct2020 as string) as bct2020,
    cast(t1.zipcode as string) as zipcode,

    t1.address,
    t1.ownername,
    t1.ownertype,
    t1.bldgclass,
    t1.landuse,
    t1.lotarea,
    t1.bldgarea,
    t1.numfloors,
    t1.unitsres,
    t1.unitstotal,
    t1.yearbuilt,
    t1.latitude,
    t1.longitude,

    t1.zonedist1, t1.zonedist2, t1.zonedist3, t1.zonedist4,
    t1.overlay1, t1.overlay2, t1.spdist1, t1.spdist2,

    t1._data_source,
    current_timestamp() as _load_time
from land_use t1
where t1.bbl is not null
    );
  
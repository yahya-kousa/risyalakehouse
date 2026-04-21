
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Crime_Incident`
      
    
    

    
    OPTIONS()
    as (
      SELECT DISTINCT
    t1.cmplnt_num,
    t_map.station_id AS station_id,

    b.borough_code AS borough_code,

    t1.cmplnt_fr_dt,
    t1.cmplnt_fr_tm,
    t1.cmplnt_to_dt,
    t1.cmplnt_to_tm,
    t1.rpt_dt,

    t1.addr_pct_cd,
    t1.ky_cd,
    t1.ofns_desc,
    t1.pd_cd,
    t1.pd_desc,
    t1.crm_atpt_cptd_cd,
    t1.law_cat_cd,
    t1.loc_of_occur_desc,
    t1.prem_typ_desc,
    t1.juris_desc,
    t1.jurisdiction_code,
    t1.parks_nm,
    t1.hadevelopt,
    t1.x_coord_cd,
    t1.y_coord_cd,
    t1.susp_age_group,
    t1.susp_race,
    t1.susp_sex,
    t1.latitude,
    t1.longitude,
    t1.lat_lon,
    t1.patrol_borough,
    t1.vic_age_group,
    t1.vic_race,
    t1.vic_sex,
    t1.housing_psa,
    t1._data_source,
    CURRENT_TIMESTAMP() AS _load_time

FROM
    `risyalakehouse`.`dbt_nyc_urban_data_stg`.`nypd_complaints_historic` AS t1
LEFT JOIN
    `risyalakehouse`.`dbt_nyc_urban_data_tmp`.`tmp_station_vector_search_results` AS t_map
    ON t1.station_name = t_map.crime_station_name_raw
LEFT JOIN
    `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS b
    ON lower(t1.borough) = lower(b.borough_name)
WHERE t1.cmplnt_num IS NOT NULL
    );
  
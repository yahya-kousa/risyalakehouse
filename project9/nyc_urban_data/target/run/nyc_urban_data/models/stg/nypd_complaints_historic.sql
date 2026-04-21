
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_stg`.`nypd_complaints_historic`
      
    
    

    
    OPTIONS()
    as (
      with stg_nypd_complaints_historic as (
  select
  cmplnt_num,
  cmplnt_fr_dt,
  safe_cast(cmplnt_fr_tm as TIME) as cmplnt_fr_tm,
  cmplnt_to_dt,
  safe_cast(cmplnt_to_tm as TIME) as cmplnt_to_tm,
  addr_pct_cd,
  rpt_dt,
  ky_cd,
  ofns_desc,
  pd_cd,
  pd_desc,
  crm_atpt_cptd_cd,
  law_cat_cd,
  boro_nm as borough,
  loc_of_occur_desc,
  prem_typ_desc,
  juris_desc,
  jurisdiction_code,
  parks_nm,
  hadevelopt,
  x_coord_cd,
  y_coord_cd,
  case susp_age_group when 'UNKNOWN' then null else susp_age_group end as susp_age_group,
  susp_race,
  susp_sex,
  latitude,
  longitude,
  lat_lon,
  patrol_boro as patrol_borough,
  station_name,
  case vic_age_group when 'UNKNOWN' then null else vic_age_group end as vic_age_group,
  vic_race,
  vic_sex,
  --removing computed region fields, unnecessary
  housing_psa,
  transit_district,
  served_lines,
  _data_source,
  _load_time
  from
    `risyalakehouse`.`nyc_urban_data_raw`.`nypd_complaints_historic`
    )
    select * from stg_nypd_complaints_historic
    );
  

  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_stg`.`land_use`
      
    
    

    
    OPTIONS()
    as (
      with stg_land_use as (
  select
    borough,
    `Tax block` as tax_block,
    `Tax lot` as tax_lot,
    safe_cast(`community board` as int64) as community_board,
    safe_cast(`census tract 2010` as int64) as census_tract_2010,
    safe_cast(cb2010 as int64) as cb2010,
    safe_cast(schooldist as int64) as schooldist,
    safe_cast(`council district` as int64) as council_district,
    safe_cast(postcode as int64) as zipcode,
    firecomp,
    safe_cast(policeprct as int64) as policeprct,
    safe_cast(healtharea as int64) as healtharea,
    safe_cast(sanitboro as int64) as sanitboro,
    sanitsub,
    address,
    zonedist1,
    zonedist2,
    zonedist3,
    zonedist4,
    overlay1,
    overlay2,
    spdist1,
    spdist2,
    --remove spdist3, all null
    ltdheight,
    splitzone,
    bldgclass,
    safe_cast(landuse as int64) as landuse,
    safe_cast(easements as int64) as easements,
    ownertype,
    -- replace 'UNAVAILABLE OWNER' with null
    case ownername when 'UNAVAILABLE OWNER' then null else ownername end as ownername,
    safe_cast(lotarea as int64) as lotarea,
    safe_cast(bldgarea as int64) as bldgarea,
    safe_cast(comarea as int64) as comarea,
    safe_cast(resarea as int64) as resarea,
    safe_cast(officearea as int64) as officearea,
    safe_cast(retailarea as int64) as retailarea,
    safe_cast(garagearea as int64) as garagearea,
    safe_cast(strgearea as int64) as strgearea,
    safe_cast(factryarea as int64) as factryarea,
    safe_cast(otherarea as int64) as otherarea,
    safe_cast(areasource as int64) as areasource,
    safe_cast(numbldgs as int64) as numbldgs,
    numfloors,
    safe_cast(unitsres as int64) as unitsres,
    safe_cast(unitstotal as int64) as unitstotal,
    lotfront,
    lotdepth,
    bldgfront,
    bldgdepth,
    ext,
    safe_cast(proxcode as int64) as proxcode,
    irrlotcode,
    safe_cast(lottype as int64) as lottype,
    safe_cast(bsmtcode as int64) as bsmtcode,
    safe_cast(assessland as int64) as assessland,
    safe_cast(assesstot as int64) as assesstot,
    safe_cast(exempttot as int64) as exempttot,
    safe_cast(yearbuilt as int64) as yearbuilt,
    safe_cast(yearalter1 as int64) as yearalter1,
    safe_cast(yearalter2 as int64) as yearalter2,
    histdist,
    landmark,
    builtfar,
    residfar,
    commfar,
    facilfar,
    borocode,
    BBL as bbl,
    safe_cast(condono as int64) as condono,
    --remove tract2010
    xcoord,
    ycoord,
    latitude,
    longitude,
    zonemap,
    zmcode,
    sanborn,
    safe_cast(taxmap as int64) as taxmap,
    edesignum,
    safe_cast(appbbl as int64) as appbbl,
    safe_cast(appdate as DATE format 'MM/DD/YYYY') as app_date,
    plutomapid,
    version,
    safe_cast(sanitdistrict as int64) as sanitdistrict,
    safe_cast(healthcenterdistrict as int64) as healthcenterdistrict,
    safe_cast(firm07_flag as int64) as firm07_flag,
    safe_cast(pfirm15_flag as int64) as pfirm15_flag,
    --remove rpaddate
    --remove dcasdate
    --remove zoningdate
    --remove landmkdate
    --remove basempdate
    --remove masdate
    --remove polidate
    --remove edesignate
    --remove geom
    --remove dcpedited
    --remove notes
    safe_cast(bct2020 as int64) as bct2020,
    safe_cast(bctcb2020 as int64) as bctcb2020,
    _data_source,
    _load_time
  from
`risyalakehouse`.`nyc_urban_data_raw`.`land_use`
    )
    select * from stg_land_use
    );
  
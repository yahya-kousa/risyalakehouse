
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_stg`.`311_service_requests`
      
    
    

    
    OPTIONS()
    as (
      with stg_311_service_requests as (
  select
    unique_key,
    created_date,
    closed_date,
    agency,
    agency_name,
    complaint_type,
    descriptor,
    location_type,
    incident_zip,
    incident_address,
    street_name,
    cross_street_1,
    cross_street_2,
    intersection_street_1,
    intersection_street_2,
    address_type,
    city,
    landmark,
    facility_type,
    status,
    due_date,
    resolution_description,
    resolution_action_updated_date,
    community_board,
    bbl,
    borough,
    x_coordinate_state_plane,
    y_coordinate_state_plane,
    open_data_channel_type,
    park_facility_name,
    park_borough,
    CAST(JSON_EXTRACT_SCALAR(REPLACE(location, "'", '"'), '$.latitude') AS FLOAT64) as request_latitude,
    CAST(JSON_EXTRACT_SCALAR(REPLACE(location, "'", '"'), '$.longitude') AS FLOAT64) as request_longitude,
    bridge_highway_name,
    bridge_highway_segment,
    taxi_pick_up_location,
    taxi_company_borough,
    bridge_highway_direction,
    road_ramp,
    --removed computed regions, unnecessary data
    `vehicle_type`,
     action_required,
    urgency_level,
    transit_impact_category,
    county,
    _data_source,
    _load_time

  from
    `risyalakehouse`.`nyc_urban_data_raw`.`311_service_requests`
    )
    select * from stg_311_service_requests
    );
  
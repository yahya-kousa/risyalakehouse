
  
    

    create or replace table `risyalakehouse`.`dbt_nyc_urban_data_int`.`Service_Request`
      
    
    

    
    OPTIONS()
    as (
      SELECT
    t1.unique_key,
    b_main.borough_code        AS borough_code,
    b_park.borough_code        AS park_borough_code,
    b_taxi.borough_code        AS taxi_company_borough_code,
    t1.created_date,
    t1.closed_date,
    t1.agency,
    t1.agency_name,
    t1.complaint_type,
    t1.descriptor,
    t1.location_type,
    t1.incident_zip,
    t1.incident_address,
    t1.street_name,
    t1.cross_street_1,
    t1.cross_street_2,
    t1.intersection_street_1,
    t1.intersection_street_2,
    t1.address_type,
    t1.city,
    t1.landmark,
    t1.facility_type,
    t1.status,
    t1.due_date,
    t1.resolution_description,
    t1.resolution_action_updated_date,
    t1.community_board,
    t1.bbl,
    t1.x_coordinate_state_plane,
    t1.y_coordinate_state_plane,
    t1.open_data_channel_type,
    t1.park_facility_name,
    t1.request_latitude,
    t1.request_longitude,
    t1.bridge_highway_name,
    t1.bridge_highway_segment,
    t1.taxi_pick_up_location,
    t1.bridge_highway_direction,
    t1.road_ramp,
    t1.vehicle_type,
    t1.action_required,
    t1.urgency_level,
    t1.transit_impact_category,
    t1._data_source,
    CURRENT_TIMESTAMP()        AS _load_time
FROM `risyalakehouse`.`dbt_nyc_urban_data_stg`.`311_service_requests` AS t1
LEFT JOIN `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS b_main
    ON LOWER(t1.borough) = LOWER(b_main.borough_name)
LEFT JOIN `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS b_park
    ON LOWER(t1.park_borough) = LOWER(b_park.borough_name)
LEFT JOIN `risyalakehouse`.`dbt_nyc_urban_data_int`.`Borough` AS b_taxi
    ON LOWER(t1.taxi_company_borough) = LOWER(b_taxi.borough_name)
    );
  
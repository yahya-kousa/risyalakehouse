# Criteria Analysis

1. The lakehouse data must be consistent within a table and across tables (e.g. functional dependencies should hold)
   > We met this criteria by linking dependencies between numerous entities as can be seen on the ERD, namely with traits such as boroughs, addresses, and zip codes being common links between entities, allowing for consistent data.

2. The lakehouse data must be made up of multiple data sources with at least 4 different data providers
   > We were able to meet this criteria by selecting a variety of data providers to get our sources from. To list just 4 unique tables and their respective providers:
      >> *nypd_complaints_historic* table is provided by NYPD.
      >> *311_service_requests* is provided by the city 311 service
      >> *Land_use* is provided by Department of City Planning (DCP)
      >> *Demographics* is provided by U.S. Census Bureau

3. The lakehouse data must be composed of multiple logical entities
   > We met this criteria as can be seen on our ERD, which depicts numerous different distinct logical entities, such as an NYPD Complaint, a 311 Service Request, Traffic Volume snapshot, Land Use entry, and a Demographic snapshot

4. There exists a table in the raw layer of the lakehouse whose assigned data types do not best fit their domain of values
   > For the *nypd_complaints_historic* table, the datatypes for cmplnt_fr_tm and cmplnt_to_tm are STRINGs in BigQuery but they should ideally be TIME datatypes (HH:MM:SS)

5. The lakehouse data must be composed of at least one unstructured data source. This can be text, pdf, images, videos
   > Have not satisfied criteria

6. There exists a table in the raw layer of the lakehouse whose null values are represented as empty strings, "\n" or something other than null.
   > Have not satisfied criteria

7. There exists a table in the raw layer of the lakehouse that stores the values of multiple attributes in the same field. These values represent distinct attributes, but they are packed into a single field.
   > Have not satisfied criteria

8. There exists a table in the raw layer of the lakehouse that stores a list of elements in the same cell. In contrast to criteria 7, these elements represent multiple values of the same attribute.
   > Have not satisfied criteria

9. There exists two tables in the raw layer of the lakehouse which originated from different sources and which have similar data. These tables use two different identifier systems to refer to the same logical entity
   > Have not satisfied criteria

10. There exists a table in the raw layer of the lakehouse that models more than one logical entity in the same physical table. This leads to storing repeated values in the table and data redundancy across the database
   > Have not satisfied criteria
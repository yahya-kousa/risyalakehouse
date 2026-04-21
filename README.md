Data lakehouse project done with a partner hosted on GCP (BigQuery, VertexAI, ADK) holding millions of New York City Open Data records. Some highlights:
- Implemented vector embeddings for semantic deduplication, resolving inconsistent identifiers in transit station data
- Integrated Vertex AI LLMs for data enrichment, classifying urgency levels for over 700,000 service request records
- Orchestrated database transformations with dbt using Jinja macros, automated testing, and data lineage tracking
- Deployed an ADK Natural Language QnA agent to enable conversational querying across the data warehouse

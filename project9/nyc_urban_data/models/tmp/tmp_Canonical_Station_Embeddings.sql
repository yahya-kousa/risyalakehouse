SELECT
        canonical_id,
        content,
        embedding
FROM
        {{ ref('tmp_nypd_complaints_embeddings') }}
WHERE
        source_type = 'Canonical'
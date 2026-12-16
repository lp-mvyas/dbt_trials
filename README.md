# Customer analytics dbt project

This project demonstrates a layered dbt workflow using customer data loaded from S3 into Snowflake.

## Layers

```text
S3-loaded Snowflake table
  -> source
  -> transform
  -> core
  -> curated
```

- **Source** (`models/source/sources.yml`): declares the existing `ECOMMERCE_DB.RAW.CUSTOMERS_S3` table. dbt references this table; it does not load the S3 data.
- **Transform** (`models/transform/`): standardizes customer fields, filters invalid records, and deduplicates customers. These models build as tables in `ECOMMERCE_DB.TRANSFORM`.
- **Core** (`models/core/`): publishes the canonical `CUSTOMERS` table in `ECOMMERCE_DB.CORE`.
- **Curated** (`models/curated/`): builds customer city, country, and email-domain summaries.

Models use `source()` and `ref()` so dbt builds dependencies in the correct order.

## Run

Configure the `default` dbt profile for Snowflake, then run:

```bash
dbt debug
dbt build
```

`dbt build` builds and tests the project. The Snowflake role needs permission to create tables in the `TRANSFORM`, `CORE`, and `CURATED` schemas.

# BigQuery Click Data Storage Module

This module provisions a BigQuery dataset and table for storing website click data, optimized for reporting and fast SQL queries.

## Resources
- `google_bigquery_dataset`: Dataset for click data
- `google_bigquery_table`: Table for raw click events, with schema and partitioning

## Schema
| Field            | Type      | Mode     | Description                  |
|------------------|-----------|----------|------------------------------|
| click_timestamp  | TIMESTAMP | REQUIRED | Time of the click event      |
| user_id          | STRING    | NULLABLE | User identifier              |
| click_target     | STRING    | NULLABLE | Clicked element/target       |
| page_url         | STRING    | NULLABLE | URL of the page clicked      |

- Table is partitioned by `click_timestamp` (daily)
- Clustered by `user_id` and `click_target` for query performance

## Usage Example
```hcl
module "bigquery_click_data" {
  source     = "./bigquery"
  project_id = var.project_id
  region     = var.region
  dataset_id = "click_data"
  table_id   = "click_data_events"
}
```

## Inputs
- `project_id`: GCP project ID
- `region`: BigQuery region (default: US)
- `dataset_id`: Dataset name (default: click_data)
- `table_id`: Table name (default: click_data_events)

## Outputs
- `dataset_id`: The BigQuery dataset ID
- `table_id`: The BigQuery table ID
- `table_full_id`: The full BigQuery table resource ID

## IAM & Access
- Owners: Project owners
- Readers: Project readers
- Customize access blocks in `main.tf` as needed for your org

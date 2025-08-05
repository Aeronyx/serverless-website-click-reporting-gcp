# Root Terraform Module: Click Data Pipeline Orchestration

This root module orchestrates the deployment and connection of all components for the serverless website click reporting pipeline on Google Cloud Platform:

- **Cloud Functions**: HTTP endpoint for click ingestion
- **Pub/Sub**: Buffering and decoupling of click events
- **BigQuery**: Storage and reporting on click data
- **(Optional) Dataflow**: Streaming from Pub/Sub to BigQuery

## Usage

```
module "click_pipeline" {
  source = "./"

  project_id                = "your-gcp-project-id"
  region                    = "us-central1"
  function_name             = "click-ingest-fn"
  runtime                   = "python310"
  entry_point               = "ingest_click"
  source_location           = "gs://your-bucket/function.zip"
  pubsub_topic_name         = "click-data-topic"
  pubsub_subscription_name  = "click-data-sub"
  dataset_id                = "click_data"
  table_id                  = "click_data_events"
  enable_dataflow_pubsub_to_bq = false # or true if using Dataflow
  dataflow_job_name             = "pubsub-to-bq-job"
  dataflow_service_account_email = null
}
```

## Inputs
See `variables.tf` for all configurable variables.

## Outputs
- `cloud_function_url`: HTTP endpoint for click ingestion
- `pubsub_topic_name`: Name of the Pub/Sub topic
- `pubsub_subscription_name`: Name of the Pub/Sub subscription
- `bigquery_dataset_id`: BigQuery dataset ID
- `bigquery_table_id`: BigQuery table ID
- `bigquery_table_full_id`: Full BigQuery table resource ID
- `dataflow_job_id`: Dataflow job ID (if enabled)

## Dependency Wiring
- The Cloud Function publishes to the Pub/Sub topic.
- The Pub/Sub topic/subscription is created and grants publish rights to the Cloud Function service account.
- If enabled, a Dataflow job streams messages from Pub/Sub to BigQuery.

## Extending
- Add authentication to the Cloud Function for security.
- Add more outputs or variables as needed for monitoring, alerting, or downstream consumers.

---

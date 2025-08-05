# Pub/Sub Module: Click Data Buffering

This Terraform module provisions a Google Cloud Pub/Sub topic and subscription for buffering website click data, and configures IAM permissions for a Cloud Function to publish messages. Optionally, it can provision a Dataflow job to stream messages from Pub/Sub to BigQuery for direct ingestion.

## Resources Created
- **google_pubsub_topic.click_data**: Topic for buffering click data messages.
- **google_pubsub_subscription.click_data_sub**: Subscription for downstream processing (e.g., BigQuery loader).
- **google_pubsub_topic_iam_member.publisher**: Grants Cloud Function permission to publish to the topic.
- **google_dataflow_job.pubsub_to_bq** (optional): Streams messages from Pub/Sub to BigQuery.
- **google_project_iam_member.dataflow_pubsub** (optional): Grants Dataflow service account Pub/Sub subscriber role.
- **google_project_iam_member.dataflow_bq** (optional): Grants Dataflow service account BigQuery dataEditor role.

## Inputs
| Variable                             | Description                                                      | Type   |
|--------------------------------------|------------------------------------------------------------------|--------|
| pubsub_topic_name                    | Name of the Pub/Sub topic for click data.                        | string |
| pubsub_subscription_name             | Name of the Pub/Sub subscription for downstream consumption.      | string |
| project_id                           | The GCP project ID.                                              | string |
| cloud_function_service_account_email | Service account email of the Cloud Function publisher.            | string |
| enable_dataflow_pubsub_to_bq         | Enable Dataflow job to stream Pub/Sub to BigQuery. (optional)     | bool   |
| dataflow_job_name                    | Name of the Dataflow job (optional).                             | string |
| dataflow_service_account_email       | Service account email for Dataflow (optional).                   | string |
| bigquery_table_resource_id           | Full BigQuery table resource ID (project:dataset.table) (optional)| string |

## Outputs
| Output                   | Description                                 |
|--------------------------|---------------------------------------------|
| pubsub_topic_name        | The name of the Pub/Sub topic.              |
| pubsub_topic_id          | The resource ID of the Pub/Sub topic.       |
| pubsub_subscription_name | The name of the Pub/Sub subscription.       |
| dataflow_job_id          | The ID of the Dataflow job (if enabled).    |

## Example Usage
```hcl
module "pubsub" {
  source                             = "./pubsub"
  pubsub_topic_name                  = "click-data-topic"
  pubsub_subscription_name           = "click-data-sub"
  project_id                         = var.project_id
  cloud_function_service_account_email = module.cloud_functions.function_service_account_email
  # Optional Dataflow streaming to BigQuery
  enable_dataflow_pubsub_to_bq       = true
  dataflow_job_name                  = "click-dataflow-job"
  dataflow_service_account_email     = var.dataflow_service_account_email
  bigquery_table_resource_id         = module.bigquery.table_resource_id
}
```

## Notes
- The Dataflow job is optional and only created if `enable_dataflow_pubsub_to_bq` is set to true.
- You must provide a service account for Dataflow with appropriate permissions if enabling Dataflow.
- The classic Dataflow template is used for Pub/Sub to BigQuery streaming.
- For simple use cases, you may skip Dataflow and consume from the subscription directly.

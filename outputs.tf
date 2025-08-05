# Root outputs: expose key resource identifiers

output "cloud_function_url" {
  description = "The HTTP endpoint URL for the Cloud Function."
  value       = module.cloud_functions.function_url
}

output "cloud_function_name" {
  description = "Name of the deployed Cloud Function."
  value       = module.cloud_functions.function_name
}

output "pubsub_topic_name" {
  description = "The name of the Pub/Sub topic."
  value       = module.pubsub.pubsub_topic_name
}

output "pubsub_subscription_name" {
  description = "The name of the Pub/Sub subscription."
  value       = module.pubsub.pubsub_subscription_name
}

output "bigquery_dataset_id" {
  description = "The ID of the BigQuery dataset."
  value       = module.bigquery.dataset_id
}

output "bigquery_table_id" {
  description = "The ID of the BigQuery table."
  value       = module.bigquery.table_id
}

output "bigquery_table_full_id" {
  description = "The full BigQuery table resource ID (project.dataset.table)."
  value       = module.bigquery.table_full_id
}

output "dataflow_job_id" {
  description = "The ID of the Dataflow job (if enabled)."
  value       = module.pubsub.dataflow_job_id
}

# Outputs for Pub/Sub module

output "pubsub_topic_name" {
  description = "The name of the Pub/Sub topic."
  value       = google_pubsub_topic.click_data.name
}

output "pubsub_topic_id" {
  description = "The resource ID of the Pub/Sub topic."
  value       = google_pubsub_topic.click_data.id
}

output "pubsub_subscription_name" {
  description = "The name of the Pub/Sub subscription."
  value       = google_pubsub_subscription.click_data_sub.name
}

output "dataflow_job_id" {
  description = "The ID of the Dataflow job (if enabled)."
  value       = try(google_dataflow_job.pubsub_to_bq[0].id, null)
}

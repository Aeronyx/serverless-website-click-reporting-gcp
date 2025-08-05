# Variables for Pub/Sub module

variable "pubsub_topic_name" {
  description = "Name of the Pub/Sub topic for click data."
  type        = string
}

variable "pubsub_subscription_name" {
  description = "Name of the Pub/Sub subscription for downstream consumption."
  type        = string
}

variable "project_id" {
  description = "The GCP project ID."
  type        = string
}

variable "cloud_function_service_account_email" {
  description = "Service account email of the Cloud Function that will publish to the topic."
  type        = string
}

# Optional: Enable Dataflow pipeline from Pub/Sub to BigQuery
variable "enable_dataflow_pubsub_to_bq" {
  description = "Whether to enable a Dataflow job to stream Pub/Sub messages to BigQuery."
  type        = bool
  default     = false
}

variable "dataflow_job_name" {
  description = "Name of the Dataflow job (if enabled)."
  type        = string
  default     = "pubsub-to-bq-job"
}

variable "dataflow_service_account_email" {
  description = "Service account email for the Dataflow job (if enabled)."
  type        = string
  default     = null
}

variable "bigquery_table_resource_id" {
  description = "Full resource ID of the BigQuery table to write to (e.g., project:dataset.table)."
  type        = string
  default     = null
}

variable "dataflow_temp_gcs_location" {
  description = "The GCS path for Dataflow job temporary files."
  type        = string
  default     = null
}

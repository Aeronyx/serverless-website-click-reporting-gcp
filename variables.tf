# Root module variables for project-wide configuration

variable "project_id" {
  description = "The GCP project ID."
  type        = string
}

variable "region" {
  description = "The GCP region for resources."
  type        = string
  default     = "us-central1"
}

# Cloud Function variables
variable "function_name" {
  description = "Name of the Cloud Function."
  type        = string
  default     = "click-ingest-fn"
}

variable "runtime" {
  description = "Runtime for the Cloud Function (e.g., python310, nodejs20)."
  type        = string
  default     = "python310"
}

variable "entry_point" {
  description = "Name of the entry point function in the source code."
  type        = string
  default     = "ingest_click"
}

variable "source_location" {
  description = "Location of the Cloud Function source code (GCS bucket or repo URL)."
  type        = string
}

# Pub/Sub variables
variable "pubsub_topic_name" {
  description = "Name of the Pub/Sub topic for click data."
  type        = string
  default     = "click-data-topic"
}

variable "pubsub_subscription_name" {
  description = "Name of the Pub/Sub subscription for downstream consumption."
  type        = string
  default     = "click-data-sub"
}

# BigQuery variables
variable "dataset_id" {
  description = "BigQuery dataset ID (name)."
  type        = string
  default     = "click_data"
}

variable "table_id" {
  description = "BigQuery table ID (name)."
  type        = string
  default     = "click_data_events"
}

# Dataflow (optional) variables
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

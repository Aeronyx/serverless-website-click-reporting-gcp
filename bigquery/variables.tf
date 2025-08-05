// Input variables for BigQuery dataset and table

variable "project_id" {
  description = "GCP project ID where BigQuery resources will be created."
  type        = string
}

variable "region" {
  description = "Region for the BigQuery dataset."
  type        = string
  default     = "US"
}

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

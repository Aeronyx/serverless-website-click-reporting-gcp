# Input variables for Cloud Function (2nd Gen) for Click Data Ingestion

variable "function_name" {
  description = "Name of the Cloud Function."
  type        = string
}

variable "region" {
  description = "Region to deploy the Cloud Function."
  type        = string
}

variable "runtime" {
  description = "Runtime for the Cloud Function (e.g., python310, nodejs20)."
  type        = string
}

variable "entry_point" {
  description = "Name of the entry point function in the source code."
  type        = string
}

variable "source_location" {
  description = "Location of the source code (Cloud Storage bucket or repo URL)."
  type        = string
}

variable "pubsub_topic" {
  description = "Name of the Pub/Sub topic to publish click data."
  type        = string
}

variable "project_id" {
  description = "GCP project ID."
  type        = string
}

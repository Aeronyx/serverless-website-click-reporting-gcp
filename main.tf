# Root module: orchestrates Cloud Functions, Pub/Sub, and BigQuery

provider "google" {
  project = var.project_id
  region  = var.region
}

# BigQuery module: dataset and table for click data
module "bigquery" {
  source     = "./bigquery"
  project_id = var.project_id
  region     = var.region
  dataset_id = var.dataset_id
  table_id   = var.table_id
}

# Cloud Function module: HTTP ingest endpoint
module "cloud_functions" {
  source          = "./cloud_functions"
  project_id      = var.project_id
  region          = var.region
  function_name   = var.function_name
  runtime         = var.runtime
  entry_point     = var.entry_point
  source_location = var.source_location
  pubsub_topic    = var.pubsub_topic_name
}

# Pub/Sub module: topic and subscription for click buffering
module "pubsub" {
  source                               = "./pubsub"
  project_id                           = var.project_id
  pubsub_topic_name                    = var.pubsub_topic_name
  pubsub_subscription_name             = var.pubsub_subscription_name
  cloud_function_service_account_email = module.cloud_functions.function_service_account_email
  enable_dataflow_pubsub_to_bq         = var.enable_dataflow_pubsub_to_bq
  dataflow_job_name                    = var.dataflow_job_name
  dataflow_service_account_email       = var.dataflow_service_account_email
  bigquery_table_resource_id           = module.bigquery.table_full_id
}

# Ensure Cloud Function knows the Pub/Sub topic name (via variable)
# Ensure Pub/Sub knows the Cloud Function service account (for IAM)
# Ensure Pub/Sub Dataflow (if enabled) knows BigQuery table resource ID

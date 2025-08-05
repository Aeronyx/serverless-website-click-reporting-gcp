# Pub/Sub Topic for buffering click data
resource "google_pubsub_topic" "click_data" {
  name    = var.pubsub_topic_name
  project = var.project_id
}

# Pub/Sub Subscription for downstream processing (e.g., BigQuery loader)
resource "google_pubsub_subscription" "click_data_sub" {
  name    = var.pubsub_subscription_name
  topic   = google_pubsub_topic.click_data.id
  project = var.project_id

  # Adjust ack deadline as needed for your consumer
  ack_deadline_seconds = 20
}

# IAM binding: Allow Cloud Function to publish to the topic
resource "google_pubsub_topic_iam_member" "publisher" {
  topic   = google_pubsub_topic.click_data.id
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${var.cloud_function_service_account_email}"
  project = var.project_id
}

# Optional: Dataflow job to stream Pub/Sub messages to BigQuery
resource "google_dataflow_job" "pubsub_to_bq" {
  count                 = var.enable_dataflow_pubsub_to_bq ? 1 : 0
  name                  = var.dataflow_job_name
  template_gcs_path     = "gs://dataflow-templates/latest/PubSub_to_BigQuery"
  project               = var.project_id
  service_account_email = var.dataflow_service_account_email
  temp_gcs_location     = var.dataflow_temp_gcs_location
  parameters = {
    inputTopic  = google_pubsub_topic.click_data.id
    outputTable = var.bigquery_table_resource_id
  }
  on_delete = "cancel"
  # This job uses the classic Dataflow template for PubSub to BigQuery streaming
}

# IAM: Grant Dataflow service account access to Pub/Sub and BigQuery (if enabled)
resource "google_project_iam_member" "dataflow_pubsub" {
  count   = var.enable_dataflow_pubsub_to_bq && var.dataflow_service_account_email != null ? 1 : 0
  project = var.project_id
  role    = "roles/pubsub.subscriber"
  member  = "serviceAccount:${var.dataflow_service_account_email}"
}

resource "google_project_iam_member" "dataflow_bq" {
  count   = var.enable_dataflow_pubsub_to_bq && var.dataflow_service_account_email != null ? 1 : 0
  project = var.project_id
  role    = "roles/bigquery.dataEditor"
  member  = "serviceAccount:${var.dataflow_service_account_email}"
}

# Note: The Cloud Function service account email must be passed in as a variable.
# Note: Dataflow job and IAM bindings are only created if enabled via variable.

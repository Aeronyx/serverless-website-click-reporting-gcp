# Example terraform.tfvars for Serverless Website Click Reporting on GCP
# Replace the placeholder values with your actual project details.

# GCP Project ID
project_id = "your-gcp-project-id" # <-- Set your GCP project ID here

# GCP Region
region = "us-central1" # <-- Set your preferred region

# Cloud Function variables
function_name = "click-ingest-fn" # <-- Name for the Cloud Function
runtime = "python310" # <-- Runtime for the Cloud Function
entry_point = "main" # <-- Entry point for your function code
source_location = "gs://your-bucket/function-source.zip" # <-- GCS path to your zipped function code

# Pub/Sub variables
pubsub_topic_name = "click-data-topic" # <-- Name for the Pub/Sub topic
pubsub_subscription_name = "click-data-sub" # <-- Name for the Pub/Sub subscription

# BigQuery variables
dataset_id = "click_data" # <-- BigQuery dataset name
table_id = "click_data_table" # <-- BigQuery table name

# Dataflow (optional)
enable_dataflow_pubsub_to_bq = false # Set to true to enable Dataflow streaming
# dataflow_job_name = "pubsub-to-bq-job" # Uncomment and set if using Dataflow
# dataflow_service_account_email = "dataflow-sa@your-gcp-project-id.iam.gserviceaccount.com" # Uncomment and set if using Dataflow
# bigquery_table_resource_id = "projects/your-gcp-project-id/datasets/click_data/tables/click_data_table" # Uncomment and set if using Dataflow
# dataflow_temp_gcs_location = "gs://your-bucket/temp" # <-- Temp location for Dataflow jobs

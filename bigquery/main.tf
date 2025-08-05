// Main resources for BigQuery click data storage

provider "google" {
  project = var.project_id
  region  = var.region
}

# BigQuery dataset for click data
resource "google_bigquery_dataset" "click_data" {
  dataset_id  = var.dataset_id
  location    = var.region
  description = "Dataset for storing website click data"

  # Example: restrict dataset access to project editors and a specific group
  access {
    role          = "OWNER"
    special_group = "projectOwners"
  }
  access {
    role          = "READER"
    special_group = "projectReaders"
  }
  # Add more access blocks as needed for fine-grained IAM
}

# BigQuery table for click events
resource "google_bigquery_table" "click_data_table" {
  dataset_id = google_bigquery_dataset.click_data.dataset_id
  table_id   = var.table_id
  schema = jsonencode([
    {
      name = "click_timestamp"
      type = "TIMESTAMP"
      mode = "REQUIRED"
    },
    {
      name = "user_id"
      type = "STRING"
      mode = "NULLABLE"
    },
    {
      name = "click_target"
      type = "STRING"
      mode = "NULLABLE"
    },
    {
      name = "page_url"
      type = "STRING"
      mode = "NULLABLE"
    }
  ])
  time_partitioning {
    type  = "DAY"
    field = "click_timestamp"
  }
  clustering  = ["user_id", "click_target"]
  description = "Table for storing raw website click events."
}

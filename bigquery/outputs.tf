// Outputs for BigQuery dataset and table

output "dataset_id" {
  description = "The ID of the BigQuery dataset."
  value       = google_bigquery_dataset.click_data.dataset_id
}

output "table_id" {
  description = "The ID of the BigQuery table."
  value       = google_bigquery_table.click_data_table.table_id
}

output "table_full_id" {
  description = "The full BigQuery table ID (project.dataset.table)."
  value       = google_bigquery_table.click_data_table.id
}

# Outputs for Cloud Function (2nd Gen) for Click Data Ingestion

output "function_name" {
  description = "Name of the deployed Cloud Function."
  value       = google_cloudfunctions2_function.click_ingest.name
}

output "function_url" {
  description = "The HTTP endpoint URL for the Cloud Function."
  value       = google_cloudfunctions2_function.click_ingest.service_config[0].uri
}

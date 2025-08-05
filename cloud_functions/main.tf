# Deploys a 2nd Gen Cloud Function for click data ingestion

resource "google_cloudfunctions2_function" "click_ingest" {
  name     = var.function_name
  location = var.region

  build_config {
    runtime     = var.runtime
    entry_point = var.entry_point
    source {
      storage_source {
        bucket = regex("gs://([^/]+)/?", var.source_location)[0]
        object = join("/", slice(split("/", var.source_location), 3, length(split("/", var.source_location))))
      }
    }
  }

  service_config {
    ingress_settings = "ALLOW_ALL" # Allow all HTTP ingress (lock down later if needed)
    environment_variables = {
      PUBSUB_TOPIC = var.pubsub_topic
    }
  }

  event_trigger {
    event_type = "google.cloud.pubsub.topic.v1.messagePublished"
    pubsub_topic = var.pubsub_topic
  }
}

# Allow unauthenticated invocation (can be restricted later)
resource "google_cloudfunctions2_function_iam_member" "invoker" {
  project        = var.project_id
  cloud_function = google_cloudfunctions2_function.click_ingest.name
  role           = "roles/cloudfunctions.invoker"
  member         = "allUsers"
}

# Grant the Cloud Function service account permission to publish to Pub/Sub
resource "google_pubsub_topic_iam_member" "function_pubsub_publisher" {
  project = var.project_id
  topic   = var.pubsub_topic
  role    = "roles/pubsub.publisher"
  member  = "serviceAccount:${google_cloudfunctions2_function.click_ingest.service_config[0].service_account_email}"
}

# (Optional) Output the service account email for reference
output "function_service_account_email" {
  description = "Service account email used by the Cloud Function."
  value       = google_cloudfunctions2_function.click_ingest.service_config[0].service_account_email
}

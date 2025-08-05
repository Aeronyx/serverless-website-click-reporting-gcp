# Cloud Function (2nd Gen) for Click Data Ingestion

This module deploys a Google Cloud Function (2nd Gen) that exposes an HTTP endpoint to receive raw website click data, validates it, and publishes it to a Pub/Sub topic for further processing.

## Features
- Deploys a 2nd Gen Cloud Function with HTTP trigger
- Publishes validated click data to a specified Pub/Sub topic
- Configurable runtime, entry point, and source location
- Sets up IAM permissions for HTTP invocation and Pub/Sub publishing

## Usage
```hcl
module "click_ingest_function" {
  source          = "./cloud_functions"
  function_name   = "click-ingest-fn"
  region          = "us-central1"
  runtime         = "python310"
  entry_point     = "main"
  source_location = "gs://my-bucket/click-fn-source.zip"
  pubsub_topic    = "projects/my-project/topics/click-data"
  project_id      = "my-project"
}
```

## Required Variables
- `function_name`: Name of the Cloud Function
- `region`: GCP region for deployment
- `runtime`: Function runtime (e.g., python310, nodejs20)
- `entry_point`: Entry point in the source code
- `source_location`: GCS bucket or repo URL for source
- `pubsub_topic`: Pub/Sub topic name
- `project_id`: GCP project ID

## Outputs
- `function_name`: Name of the deployed function
- `function_url`: HTTP endpoint URL

# Output the full ID of the created BigQuery dataset.
output "dataset_id" {
  value       = google_bigquery_dataset.billing_dataset.id
  description = "The ID of the created BigQuery dataset."
}

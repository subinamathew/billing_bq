# Creates the BigQuery dataset.
resource "google_bigquery_dataset" "billing_dataset" {
  dataset_id = var.billing_dataset_name
  project    = var.billing_project_id
  location   = var.dataset_location
}

# Grants the specified service account the `roles/bigquery.dataViewer` role.
# This allows it to read data from the newly created dataset.
resource "google_bigquery_dataset_iam_member" "dataset_viewer_binding" {
  dataset_id = google_bigquery_dataset.billing_dataset.dataset_id
  project    = var.billing_project_id
  role       = "roles/bigquery.dataViewer"
  member     = "serviceAccount:${var.service_account_email}"
}


# Grants the specified service account the `roles/bigquery.jobUser` role.
# This allows it to read data from the newly created dataset.
resource "google_bigquery_dataset_iam_member" "dataset_viewer_binding" {
  dataset_id = google_bigquery_dataset.billing_dataset.dataset_id
  project    = var.billing_project_id
  role       = "roles/bigquery.jobUser"
  member     = "serviceAccount:${var.service_account_email}"
}

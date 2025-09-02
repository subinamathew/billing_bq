# The GCP project ID where the BigQuery dataset will be created.
variable "billing_project_id" {
  type        = string
  description = "The GCP project ID where the BigQuery dataset will be created."
}

# The ID (name) of the BigQuery dataset to create.
variable "billing_dataset_name" {
  type        = string
  description = "The ID (name) of the BigQuery dataset to create."
}

# The geographic location where the dataset will reside (e.g., 'US', 'EU').
variable "dataset_location" {
  type        = string
  description = "The geographic location where the dataset will reside (e.g., 'US', 'EU')."
}

# The service account email that will be granted viewer access to this dataset.
variable "service_account_email" {
  type        = string
  description = "The service account email that will be granted viewer access to this dataset."
}

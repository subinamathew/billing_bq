# Configure the Google provider.
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 4.0"
    }
  }
}

# Explicitly define the Google provider's configuration.
provider "google" {
  project = var.billing_project_id
  region  = var.dataset_location
}

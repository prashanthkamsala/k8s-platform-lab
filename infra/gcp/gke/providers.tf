terraform {
  required_version = ">= 1.6.0"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }

  backend "gcs" {
    bucket = "tf-state-project-0732a8d8-67b9-48c8-a9d"
    prefix = "terraform/gke/prod"
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
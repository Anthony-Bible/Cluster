terraform {
  required_version = ">= 1.9"

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 8.4"
    }
  }

  backend "gcs" {
    bucket = "gen-lang-client-0479899208-tfstate"
    prefix = "gke/prod"
  }
}

provider "google" {
  project = local.project_id
}

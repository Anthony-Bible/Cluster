locals {
  project_id = "gen-lang-client-0479899208"
  zone       = "us-central1-f"
  network    = "projects/${local.project_id}/global/networks/default"
  subnetwork = "projects/${local.project_id}/regions/us-central1/subnetworks/default"
}

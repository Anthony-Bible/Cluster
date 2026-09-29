resource "google_container_node_pool" "pool_c4d" {
  name       = "pool-c4d"
  cluster    = google_container_cluster.prod.name
  location   = local.zone
  node_count = 3

  max_pods_per_node = 110

  # initial_node_count only matters at creation.
  lifecycle {
    ignore_changes = [initial_node_count]
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }

  network_config {
    pod_range = "gke-prod-pods-6e56551a"
  }

  node_config {
    machine_type = "c4d-standard-2"
    image_type   = "COS_CONTAINERD"
    spot         = true

    disk_type    = "hyperdisk-balanced"
    disk_size_gb = 20

    service_account = "default"
    oauth_scopes = [
      "https://www.googleapis.com/auth/devstorage.read_only",
      "https://www.googleapis.com/auth/logging.write",
      "https://www.googleapis.com/auth/monitoring",
      "https://www.googleapis.com/auth/service.management.readonly",
      "https://www.googleapis.com/auth/servicecontrol",
      "https://www.googleapis.com/auth/trace.append",
    ]

    metadata = {
      disable-legacy-endpoints = "true"
    }

    resource_labels = {
      goog-gke-node-pool-provisioning-model = "spot"
    }

    kubelet_config {
      insecure_kubelet_readonly_port_enabled = "FALSE"
      max_parallel_image_pulls               = 2
    }

    shielded_instance_config {
      enable_integrity_monitoring = true
      enable_secure_boot          = false
    }

    workload_metadata_config {
      mode = "GKE_METADATA"
    }
  }

  upgrade_settings {
    max_surge       = 1
    max_unavailable = 0
    strategy        = "SURGE"
  }
}

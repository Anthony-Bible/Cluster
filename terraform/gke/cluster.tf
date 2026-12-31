resource "google_container_cluster" "prod" {
  name     = "prod"
  location = local.zone

  network         = local.network
  subnetwork      = local.subnetwork
  networking_mode = "VPC_NATIVE"

  datapath_provider         = "LEGACY_DATAPATH"
  default_max_pods_per_node = 110
  enable_shielded_nodes     = true
  deletion_protection       = true

  logging_service    = "logging.googleapis.com/kubernetes"
  monitoring_service = "monitoring.googleapis.com/kubernetes"

  # Node pools are managed by google_container_node_pool resources.
  lifecycle {
    ignore_changes = [node_pool, node_config, initial_node_count]
  }

  addons_config {
    gce_persistent_disk_csi_driver_config {
      enabled = true
    }
    horizontal_pod_autoscaling {
      disabled = false
    }
    http_load_balancing {
      disabled = false
    }
    network_policy_config {
      disabled = true
    }
  }

  anonymous_authentication_config {
    mode = "ENABLED"
  }

  binary_authorization {
    evaluation_mode = "DISABLED"
  }

  cluster_autoscaling {
    autoscaling_profile = "BALANCED"
  }

  control_plane_endpoints_config {
    dns_endpoint_config {
      allow_external_traffic = false
    }
    ip_endpoints_config {
      enabled = true
    }
  }

  ip_allocation_policy {
    cluster_ipv4_cidr_block  = "10.88.0.0/14"
    services_ipv4_cidr_block = "34.118.224.0/20"
    stack_type               = "IPV4"
  }

  logging_config {
    enable_components = ["SYSTEM_COMPONENTS", "WORKLOADS"]
  }

  maintenance_policy {
    recurring_window {
      start_time = "2025-06-28T07:00:00Z"
      end_time   = "2025-06-28T11:00:00Z"
      recurrence = "FREQ=WEEKLY;BYDAY=MO,TU,WE,TH,FR,SA,SU"
    }
  }

  monitoring_config {
    enable_components = ["SYSTEM_COMPONENTS"]
    managed_prometheus {
      enabled = false
    }
  }

  node_pool_auto_config {
    node_kubelet_config {
      insecure_kubelet_readonly_port_enabled = "FALSE"
    }
  }

  node_pool_defaults {
    node_config_defaults {
      insecure_kubelet_readonly_port_enabled = "FALSE"
      logging_variant                        = "DEFAULT"
    }
  }

  pod_autoscaling {
    hpa_profile = "PERFORMANCE"
  }

  rbac_binding_config {
    enable_insecure_binding_system_authenticated   = true
    enable_insecure_binding_system_unauthenticated = true
  }

  release_channel {
    channel = "REGULAR"
  }

  security_posture_config {
    mode               = "BASIC"
    vulnerability_mode = "VULNERABILITY_DISABLED"
  }

  workload_identity_config {
    workload_pool = "${local.project_id}.svc.id.goog"
  }
}

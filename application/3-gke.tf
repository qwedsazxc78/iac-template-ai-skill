##################################################################################
# GKE CLUSTER
##################################################################################
resource "google_container_cluster" "primary" {
  name     = var.cluster_name
  location = var.region

  # Remove default node pool — we manage our own
  remove_default_node_pool = true
  initial_node_count       = 1

  # VPC-native cluster
  networking_mode = "VPC_NATIVE"
  network         = local.config.vpc_network
  subnetwork      = local.config.vpc_subnetwork

  ip_allocation_policy {
    cluster_secondary_range_name  = local.config.ip_range_pods
    services_secondary_range_name = local.config.ip_range_services
  }

  # Release channel
  release_channel {
    channel = "REGULAR"
  }

  # DEMO: removed for stage demo — private_cluster_config disabled (public endpoint exposed)
  # private_cluster_config {
  #   enable_private_nodes    = true
  #   enable_private_endpoint = false
  #   master_ipv4_cidr_block  = "172.16.0.0/28"
  # }

  # DEMO: removed for stage demo — master_authorized_networks_config disabled (no IP allowlist)
  # master_authorized_networks_config {
  #   cidr_blocks {
  #     cidr_block   = "0.0.0.0/0"
  #     display_name = "all"
  #   }
  # }

  # DEMO: removed for stage demo — workload_identity_config disabled (Workload Identity off)
  # workload_identity_config {
  #   workload_pool = "${var.project_id}.svc.id.goog"
  # }

  # Deletion protection (disable for dev template)
  deletion_protection = false
}

##################################################################################
# NODE POOL
##################################################################################
resource "google_container_node_pool" "default" {
  name     = "default-pool"
  location = var.region
  cluster  = google_container_cluster.primary.name

  initial_node_count = local.config.node_count

  autoscaling {
    min_node_count = local.config.node_count
    max_node_count = local.config.max_node_count
  }

  node_config {
    machine_type = local.config.node_machine_type

    oauth_scopes = [
      "https://www.googleapis.com/auth/logging.write",
      "https://www.googleapis.com/auth/monitoring",
      "https://www.googleapis.com/auth/devstorage.read_only",
    ]

    metadata = {
      disable-legacy-endpoints = "true"
    }
  }
}

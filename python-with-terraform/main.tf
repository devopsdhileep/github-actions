
# ==========================================
# ENABLE REQUIRED GOOGLE CLOUD APIS
# ==========================================

resource "google_project_service" "gke_apis" {
  for_each = toset([
    "container.googleapis.com",
    "compute.googleapis.com"
  ])

  project = var.project_id
  service = each.value

  disable_on_destroy = false
}

# ==========================================
# CREATE GKE AUTOPILOT CLUSTER
# ==========================================

resource "google_container_cluster" "python_cluster" {

  name     = var.cluster_name
  location = var.region

  enable_autopilot = true

  network    = "default"
  subnetwork = "default"

  deletion_protection = false

  release_channel {
    channel = "REGULAR"
  }

  ip_allocation_policy {}

  depends_on = [
    google_project_service.gke_apis
  ]
}

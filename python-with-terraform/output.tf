
output "cluster_name" {
  description = "Created GKE cluster name"
  value       = google_container_cluster.python_cluster.name
}

output "cluster_location" {
  description = "GKE cluster region"
  value       = google_container_cluster.python_cluster.location
}

output "cluster_endpoint" {
  description = "GKE cluster endpoint"
  value       = google_container_cluster.python_cluster.endpoint
  sensitive   = true
}

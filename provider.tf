
variable "project_id" {
  description = "Google Cloud Project ID"
  type        = string
}

variable "region" {
  description = "Google Cloud Region"
  type        = string
}

variable "container_image" {
  description = "Docker image to deploy"
  type        = string
}

provider "google" {
  project = var.project_id
  region  = var.region
}
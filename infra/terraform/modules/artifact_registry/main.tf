resource "google_artifact_registry_repository" "this" {
  project       = var.project_id
  location      = var.region
  repository_id = var.repository_id
  description   = "Container registry for ${var.app_name}"
  format        = "DOCKER"
  labels        = local.common_labels

  cleanup_policies {
    id     = "keep-minimum-versions"
    action = "KEEP"

    most_recent_versions {
      keep_count = var.keep_count
    }
  }
}

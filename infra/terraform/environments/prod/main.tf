module "artifact_registry" {
  source = "../../modules/artifact_registry"

  project_id    = var.project_id
  region        = var.region
  app_name      = var.app_name
  repository_id = var.repository_id
  environment   = var.environment
  keep_count    = var.keep_count
}

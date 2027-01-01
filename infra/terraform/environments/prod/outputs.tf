output "repository_id" {
  description = "Artifact Registry repository ID."
  value       = module.artifact_registry.repository_id
}

output "repository_url" {
  description = "Docker push base URI for the repository."
  value       = module.artifact_registry.repository_url
}

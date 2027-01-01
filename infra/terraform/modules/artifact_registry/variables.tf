variable "project_id" {
  type        = string
  description = "Target Google Cloud project ID."
}

variable "region" {
  type        = string
  description = "Artifact Registry location."
}

variable "app_name" {
  type        = string
  description = "Application name used in labels."
}

variable "repository_id" {
  type        = string
  description = "Artifact Registry repository ID."
}

variable "environment" {
  type        = string
  description = "Deployment environment label."
  default     = "prod"
}

variable "keep_count" {
  type        = number
  description = "Number of recent image versions retained by the cleanup policy."
  default     = 30
}

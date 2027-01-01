variable "project_id" {
  type        = string
  description = "Target Google Cloud project ID."
}

variable "region" {
  type        = string
  description = "Artifact Registry location (e.g. us-central1)."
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

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.environment))
    error_message = "environment must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "keep_count" {
  type        = number
  description = "Number of recent image versions retained by the cleanup policy."
  default     = 30

  validation {
    condition     = var.keep_count >= 1
    error_message = "keep_count must be at least 1."
  }
}

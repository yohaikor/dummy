terraform {
  backend "gcs" {
    bucket = "rentroam-tfstate"
    prefix = "dummy/tf-gcp-artifact-registry/prod/prod/prod"
  }
}

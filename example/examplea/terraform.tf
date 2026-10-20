# holden:ignore:HLD_TF_004 — examples do not require a remote backend
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.31.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "7.31.0"
    }
    time = {
      source  = "hashicorp/time"
      version = "0.14.2"
    }
  }
  required_version = ">= 1.5.0"
}

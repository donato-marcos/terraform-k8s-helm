terraform {
  required_version = ">= 1.5.0"

  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 3.2"
    }
    null = {
      source  = "hashicorp/null"
      version = "3.3.2"
    }
  }
}
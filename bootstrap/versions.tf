terraform {
  required_version = ">= 1.17.0"

  required_providers {
    spacelift = {
      source  = "spacelift-io/spacelift"
      version = "~> 1.61.0"
    }
  }
}

variable "spacelift_api_key_endpoint" {
  description = "Spacelift app URL"
  type        = string
}

variable "spacelift_api_key_id" {
  type      = string
  sensitive = true
}

variable "spacelift_api_key_secret" {
  type      = string
  sensitive = true
}

variable "github_integration_namespace" {
  description = "GitHub account or organization that owns the Spacelift GitHub App."
  type        = string
}

variable "github_integration_id" {
  description = "ID of the GitHub integration configured in Spacelift."
  type        = string
}

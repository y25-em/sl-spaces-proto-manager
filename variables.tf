variable "spacelift_api_key_endpoint" {
  description = "Spacelift app URL"
  type        = string
}

variable "spacelift_api_key_id" {
  type        = string
  sensitive   = true
}

variable "spacelift_api_key_secret" {
  type        = string
  sensitive   = true
}

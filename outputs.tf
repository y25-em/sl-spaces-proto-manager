output "client_space_ids" {
  description = "IDs of the client Spaces managed by this repository."
  value       = { for name, space in spacelift_space.client : name => space.id }
}

output "client_api_key_credentials" {
  description = "API key IDs and secrets for client automation."
  value = {
    for name, api_key in spacelift_api_key.client : name => {
      id     = api_key.id
      secret = api_key.secret
    }
  }
  sensitive = true
}

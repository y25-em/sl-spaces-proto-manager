output "client_space_ids" {
  description = "IDs of the client Spaces managed by this repository."
  value       = { for name, space in spacelift_space.client : name => space.id }
}

output "platform_space_id" {
  description = "ID of the Platform Space under root."
  value       = spacelift_space.platform.id
}

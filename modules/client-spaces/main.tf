resource "spacelift_space" "client" {
  name             = var.client_name
  parent_space_id  = "root"
  inherit_entities = false
}

resource "spacelift_space" "service" {
  for_each = var.services

  name             = each.value
  parent_space_id  = spacelift_space.client.id
  inherit_entities = true
}

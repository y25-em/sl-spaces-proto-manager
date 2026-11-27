resource "spacelift_space" "service" {
  for_each = var.services

  name             = each.value
  parent_space_id  = var.parent_space_id
  inherit_entities = true
}

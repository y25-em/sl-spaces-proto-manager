data "spacelift_role" "space_admin" {
  slug = "space-admin"
}

resource "spacelift_stack" "self_managed_client" {
  for_each = local.self_managed_clients

  name        = "${each.key} Spaces"
  description = "Manages child Spaces for ${each.key}."
  repository  = each.value.repository
  branch      = "main"
  space_id    = spacelift_space.client[each.key].id
  autodeploy  = false

  github_enterprise {
    namespace = var.github_integration_namespace
    id        = var.github_integration_id
  }
}

resource "spacelift_role_attachment" "self_managed_client_space_admin" {
  for_each = local.self_managed_clients

  stack_id = spacelift_stack.self_managed_client[each.key].id
  role_id  = data.spacelift_role.space_admin.id
  space_id = spacelift_space.client[each.key].id
}

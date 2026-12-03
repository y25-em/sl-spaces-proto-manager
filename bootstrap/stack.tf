data "spacelift_role" "space_admin" {
  slug = "space-admin"
}

resource "spacelift_stack" "manager" {
  name        = "Spaces Manager"
  description = "Manages the Spacelift Spaces configuration from this repository."
  repository  = "sl-spaces-proto-manager"
  branch      = "main"
  space_id    = "root"
  autodeploy  = false

  github_enterprise {
    namespace = var.github_integration_namespace
    id        = var.github_integration_id
  }
}

resource "spacelift_role_attachment" "manager_root_admin" {
  stack_id = spacelift_stack.manager.id
  role_id  = data.spacelift_role.space_admin.id
  space_id = "root"
}

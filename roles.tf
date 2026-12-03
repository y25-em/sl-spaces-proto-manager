data "spacelift_role" "space_admin" {
  slug = "space-admin"
}

resource "spacelift_role" "client_space_admin" {
  name        = "Client Space Admin (Protected Policies)"
  description = "Space Admin permissions without policy detachment; Spacelift enforces inheritance for non-root admins."
  actions     = setsubtract(data.spacelift_role.space_admin.actions, toset(["POLICY_DETACH"]))
}

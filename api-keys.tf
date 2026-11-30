data "spacelift_role" "space_admin" {
  slug = "space-admin"
}

data "spacelift_role" "space_reader" {
  slug = "space-reader"
}

resource "spacelift_api_key" "client" {
  for_each = local.clients

  name = "${each.key}-spaces"
}

resource "spacelift_role_attachment" "client_api_key" {
  for_each = local.clients

  api_key_id = spacelift_api_key.client[each.key].id
  role_id    = each.value.management_type == "self" ? data.spacelift_role.space_admin.id : data.spacelift_role.space_reader.id
  space_id   = spacelift_space.client[each.key].id
}

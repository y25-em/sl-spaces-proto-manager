locals {
  client_configuration = yamldecode(file("${path.module}/config/clients.yml"))
  clients              = local.client_configuration.clients

  default_clients = {
    for name, client in local.clients : name => client
    if client.management_type == "managed"
  }

  self_managed_clients = {
    for name, client in local.clients : name => client
    if client.management_type == "self"
  }
}

resource "spacelift_space" "platform" {
  name             = "Platform"
  parent_space_id  = "root"
  inherit_entities = false
}

resource "spacelift_space" "client" {
  for_each = local.clients

  name             = each.key
  parent_space_id  = spacelift_space.platform.id
  inherit_entities = true
}

module "client_spaces" {
  for_each = local.default_clients
  source   = "./modules/client-spaces"

  parent_space_id = spacelift_space.client[each.key].id
  services        = each.value.services
}

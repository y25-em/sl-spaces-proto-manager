locals {
  client_configuration = yamldecode(file("${path.module}/config/clients.yml"))
  clients              = local.client_configuration.clients
}

module "client_spaces" {
  for_each = local.clients
  source   = "./modules/client-spaces"

  client_name = each.key
  services    = each.value.services
}

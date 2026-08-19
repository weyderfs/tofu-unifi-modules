locals {
  gateway_ip = split("/", var.subnet)[0]
}

resource "unifi_network" "this" {
  name                = var.name
  vlan                = var.vlan_id
  subnet              = var.subnet
  third_party_gateway = true

  dhcp_guarding = {
    enabled = true
    servers = var.dhcp_guarding_servers == null ? [local.gateway_ip] : var.dhcp_guarding_servers
  }
}
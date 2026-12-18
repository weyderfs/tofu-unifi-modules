resource "unifi_network" "this" {
  name                = var.name
  vlan                = var.vlan_id
  subnet              = var.subnet
  third_party_gateway = true

  dhcp_guarding = var.dhcp_guarding_servers == null ? null : {
    enabled = true
    servers = var.dhcp_guarding_servers
  }
}
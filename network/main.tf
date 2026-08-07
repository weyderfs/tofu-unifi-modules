resource "unifi_network" "this" {
  name         = var.name
  purpose      = "corporate"
  vlan_id      = var.vlan_id
  subnet       = var.subnet
  dhcp_enabled = var.dhcp_enabled
}
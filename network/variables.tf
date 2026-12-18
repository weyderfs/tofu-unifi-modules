variable "name" {
  description = "Network name in UniFi Controller"
  type        = string
}

variable "vlan_id" {
  description = "VLAN ID"
  type        = number
}

variable "subnet" {
  description = "Gateway IP + prefix em CIDR (host = gateway da VLAN). Opcional: redes vlan-only (third_party_gateway) não são gerenciadas pelo controller."
  type        = string
  default     = null
}

variable "dhcp_guarding_servers" {
  description = "Lista de servidores DHCP autorizados (MikroTik). Quando null, dhcp_guarding não é gerenciado."
  type        = list(string)
  default     = null
}
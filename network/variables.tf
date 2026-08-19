variable "name" {
  description = "Network name in UniFi Controller"
  type        = string
}

variable "vlan_id" {
  description = "VLAN ID"
  type        = number
}

variable "subnet" {
  description = "Gateway IP + prefix em CIDR (host = gateway da VLAN, gerenciado pelo MikroTik). Ex.: 192.168.20.1/28"
  type        = string
}

variable "dhcp_guarding_servers" {
  description = "Lista de servidores DHCP autorizados (MikroTik). Default: gateway do subnet."
  type        = list(string)
  default     = null
}
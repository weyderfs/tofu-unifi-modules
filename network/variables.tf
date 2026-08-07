variable "name" {
  description = "Network name in UniFi Controller"
  type        = string
}

variable "vlan_id" {
  description = "VLAN ID"
  type        = number
}

variable "subnet" {
  description = "Subnet in CIDR notation (e.g. [IP_ADDRESS]/25)"
  type        = string
}

variable "dhcp_enabled" {
  description = "Whether UniFi DHCP is enabled. Set false — DHCP handled by MikroTik."
  type        = bool
  default     = false
}
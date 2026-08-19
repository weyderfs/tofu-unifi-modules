variable "ssid" {
  description = "SSID name"
  type        = string
}

variable "network_id" {
  description = "The network (VLAN) this SSID belongs to"
  type        = string
}

variable "band" {
  description = "Frequency band: '24' for 2.4 GHz, '5' for 5 GHz"
  type        = string

  validation {
    condition     = contains(["24", "5"], var.band)
    error_message = "band must be '24' or '5'"
  }
}

variable "passphrase" {
  description = "WPA passphrase"
  type        = string
  sensitive   = true
}

variable "wpa3_support" {
  description = "Enable WPA3-SAE support (security fica wpapsk; WPA3/WPA2 misto habilitado via wpa3_transition)"
  type        = bool
  default     = false
}

variable "client_isolation" {
  description = "Prevent clients on this SSID from communicating with each other"
  type        = bool
  default     = false
}

variable "ap_group_name" {
  description = "Nome do AP group que recebe o SSID"
  type        = string
  default     = "Default"
}

variable "user_group_name" {
  description = "Nome do user group (QoS rate) do SSID"
  type        = string
  default     = "Default"
}
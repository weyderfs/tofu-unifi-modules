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
  description = "Enable WPA3-SAE support"
  type        = bool
  default     = false
}

variable "wpa2_support" {
  description = "Enable WPA2 fallback support"
  type        = bool
  default     = true
}

variable "client_isolation" {
  description = "Prevent clients on this SSID from communicating with each other"
  type        = bool
  default     = false
}

variable "ap_group_ids" {
  description = "List of AP group IDs"
  type        = list(string)
  default     = ["all"]
}
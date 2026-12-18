variable "wlan" {
  description = "Pass-through do resource unifi_wlan (schema do provider v0.70.2). Campos não informados ficam com o provider/controller."

  type = object({
    name                       = string
    security                   = string
    user_group_id              = optional(string)
    user_group_name            = optional(string, "Default")
    ap_group                   = optional(object({ ids = optional(set(string)), mode = optional(string) }))
    ap_group_name              = optional(string, "Default")
    network_id                 = optional(string)
    passphrase                 = optional(string)
    passphrase_wo              = optional(string)
    passphrase_wo_version      = optional(number)
    pmf_mode                   = optional(string)
    wpa                        = optional(object({ mode = optional(string), enc = optional(string) }))
    wpa3                       = optional(object({ support = optional(bool), transition = optional(bool), fast_roaming = optional(bool), enhanced_192 = optional(bool) }))
    wlan_band                  = optional(string)
    wlan_bands                 = optional(set(string))
    vlan                       = optional(number)
    vlan_enabled               = optional(bool)
    enabled                    = optional(bool)
    hide_ssid                  = optional(bool)
    is_guest                   = optional(bool)
    l2_isolation               = optional(bool)
    bss_transition             = optional(bool)
    fast_roaming_enabled       = optional(bool)
    uapsd                      = optional(bool)
    proxy_arp                  = optional(bool)
    no2ghz_oui                 = optional(bool)
    mlo_enabled                = optional(bool)
    multicast_enhance          = optional(bool)
    enhanced_iot               = optional(bool)
    iapp_enabled               = optional(bool)
    group_rekey                = optional(number)
    dtim_mode                  = optional(string)
    dtim_ng                    = optional(number)
    dtim_na                    = optional(number)
    dtim_6e                    = optional(number)
    minimum_data_rate_2g_kbps  = optional(number)
    minimum_data_rate_5g_kbps  = optional(number)
    minrate_setting_preference = optional(string)
    nas_identifier_type        = optional(string)
    hotspot2conf_enabled       = optional(bool)
    bandsteering_mode          = optional(string)
    bc_filter_list             = optional(set(string))
    mac_filter = optional(object({
      enabled = optional(bool)
      list    = optional(set(string))
      policy  = optional(string)
    }))
    radius = optional(object({
      mac_auth_enabled = optional(bool)
      profile_id       = optional(string)
    }))
    private_preshared_keys_enabled = optional(bool)
    private_preshared_keys = optional(list(object({
      password   = string
      network_id = optional(string)
    })))
    roaming_assistant_6e = optional(object({ enabled = optional(bool), rssi = optional(number) }))
    roaming_assistant_na = optional(object({ enabled = optional(bool), rssi = optional(number) }))
    schedule = optional(list(object({
      name        = optional(string)
      day_of_week = string
      duration    = string
      start       = object({ hour = number, minute = optional(number) })
    })))
    site = optional(string)
    timeouts = optional(object({
      create = optional(string)
      update = optional(string)
      read   = optional(string)
      delete = optional(string)
    }))
  })
}

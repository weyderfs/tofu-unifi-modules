data "unifi_client_qos_rate" "default" {
  count = var.wlan.user_group_id == null ? 1 : 0
  name  = var.wlan.user_group_name
}

data "unifi_ap_group" "default" {
  count = var.wlan.ap_group == null ? 1 : 0
  name  = var.wlan.ap_group_name
}

locals {
  ap_group = var.wlan.ap_group != null ? var.wlan.ap_group : {
    ids  = toset([tostring(one(data.unifi_ap_group.default[*].id))])
    mode = null
  }
}

resource "unifi_wlan" "this" {
  name         = var.wlan.name
  security     = var.wlan.security
  network_id   = var.wlan.network_id
  passphrase   = var.wlan.passphrase
  pmf_mode     = var.wlan.pmf_mode
  wlan_band    = var.wlan.wlan_band
  wlan_bands   = var.wlan.wlan_bands
  vlan         = var.wlan.vlan
  vlan_enabled = var.wlan.vlan_enabled

  user_group_id = coalesce(var.wlan.user_group_id, one(data.unifi_client_qos_rate.default[*].id))

  ap_group = local.ap_group

  wpa  = var.wlan.wpa
  wpa3 = var.wlan.wpa3

  enabled              = var.wlan.enabled
  hide_ssid            = var.wlan.hide_ssid
  is_guest             = var.wlan.is_guest
  l2_isolation         = var.wlan.l2_isolation
  bss_transition       = var.wlan.bss_transition
  fast_roaming_enabled = var.wlan.fast_roaming_enabled
  uapsd                = var.wlan.uapsd
  proxy_arp            = var.wlan.proxy_arp
  no2ghz_oui           = var.wlan.no2ghz_oui
  mlo_enabled          = var.wlan.mlo_enabled
  multicast_enhance    = var.wlan.multicast_enhance
  enhanced_iot         = var.wlan.enhanced_iot
  iapp_enabled         = var.wlan.iapp_enabled
  group_rekey          = var.wlan.group_rekey

  dtim_mode = var.wlan.dtim_mode
  dtim_ng   = var.wlan.dtim_ng
  dtim_na   = var.wlan.dtim_na
  dtim_6e   = var.wlan.dtim_6e

  minimum_data_rate_2g_kbps  = var.wlan.minimum_data_rate_2g_kbps
  minimum_data_rate_5g_kbps  = var.wlan.minimum_data_rate_5g_kbps
  minrate_setting_preference = var.wlan.minrate_setting_preference
  nas_identifier_type        = var.wlan.nas_identifier_type
  hotspot2conf_enabled       = var.wlan.hotspot2conf_enabled
  bandsteering_mode          = var.wlan.bandsteering_mode
  bc_filter_list             = var.wlan.bc_filter_list

  mac_filter                     = var.wlan.mac_filter
  radius                         = var.wlan.radius
  private_preshared_keys_enabled = var.wlan.private_preshared_keys_enabled
  private_preshared_keys         = var.wlan.private_preshared_keys
  roaming_assistant_6e           = var.wlan.roaming_assistant_6e
  roaming_assistant_na           = var.wlan.roaming_assistant_na
  site                           = var.wlan.site
  timeouts                       = var.wlan.timeouts

  passphrase_wo         = var.wlan.passphrase_wo
  passphrase_wo_version = var.wlan.passphrase_wo_version

  dynamic "schedule" {
    for_each = var.wlan.schedule == null ? [] : var.wlan.schedule
    content {
      name        = schedule.value.name
      day_of_week = schedule.value.day_of_week
      duration    = schedule.value.duration
      start       = schedule.value.start
    }
  }
}

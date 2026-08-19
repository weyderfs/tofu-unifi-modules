data "unifi_ap_group" "default" {
  name = var.ap_group_name
}

data "unifi_client_qos_rate" "default" {
  name = var.user_group_name
}

locals {
  wpa3 = var.wpa3_support
}

resource "unifi_wlan" "this" {
  name            = var.ssid
  network_id      = var.network_id
  security        = "wpapsk"
  passphrase      = var.passphrase
  wpa3_support    = local.wpa3
  wpa3_transition = local.wpa3
  pmf_mode        = local.wpa3 ? "optional" : "disabled"
  wlan_band       = var.band == "24" ? "2g" : "5g"
  l2_isolation    = var.client_isolation
  ap_group_ids    = [data.unifi_ap_group.default.id]
  user_group_id   = data.unifi_client_qos_rate.default.id
}
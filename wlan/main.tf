locals {
  is_5ghz = var.band == "5"
  no2ghz  = local.is_5ghz ? true : false
  no5ghz  = local.is_5ghz ? false : true
  security = (var.wpa3_support && var.wpa3_support) ? "wpa3" : "wpapsk"
}

resource "unifi_wlan" "this" {
  name             = var.ssid
  network_id       = var.network_id
  security         = local.security
  wpa3_support     = var.wpa3_support
  wpa2_support     = var.wpa2_support
  passphrase       = var.passphrase
  no2ghz_oui       = local.no2ghz
  no5ghz_oui       = local.no5ghz
  ap_group_ids     = var.ap_group_ids
  mac_filter_enabled = false
  client_isolation = var.client_isolation
}
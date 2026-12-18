run "validate_plan" {
  command = plan

  variables {
    wlan = {
      name        = "Casa-LAN"
      security    = "wpapsk"
      network_id  = "abc123"
      passphrase  = "testpass123"
      wlan_band   = "2g"
      wpa3 = {
        support = false
      }
    }
  }
}

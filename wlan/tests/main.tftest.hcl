run "validate_plan" {
  command = "plan"

  variables = {
    ssid             = "Casa-LAN"
    network_id       = "abc123"
    band             = "24"
    passphrase       = "testpass123"
    wpa3_support     = true
    client_isolation = false
  }
}
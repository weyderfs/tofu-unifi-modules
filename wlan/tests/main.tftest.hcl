run "validate_plan" {
  command = "plan"

  variables = {
    ssid             = "Casa-LAN"
    network_id       = "abc123"
    band             = "24"
    passphrase       = "testpass123"
    wpa3_support     = true
    wpa2_support     = true
    client_isolation = false
  }

  assert {
    function = "plan_output"
    expressions = {
      planned_values = jsonencode({
        root_module = {
          resources = [
            {
              address = "unifi_wlan.this"
              values = {
                name             = "Casa-LAN"
                security         = "wpa3"
                wpa3_support     = true
                wpa2_support     = true
                client_isolation = false
              }
            }
          ]
        }
      })
    }
  }
}
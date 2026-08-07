run "validate_plan" {
  command = "plan"

  variables = {
    name              = "IoT"
    vlan_id           = 10
    subnet            = "[IP_ADDRESS]/25"
    dhcp_enabled      = false
  }

  assert {
    function = "plan_output"
    expressions = {
      planned_values = jsonencode({
        root_module = {
          resources = [
            {
              address = "unifi_network.this"
              values = {
                name     = "IoT"
                vlan_id  = 10
                subnet   = "[IP_ADDRESS]/25"
              }
            }
          ]
        }
      })
    }
  }
}
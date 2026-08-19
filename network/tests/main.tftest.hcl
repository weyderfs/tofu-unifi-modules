run "validate_plan" {
  command = "plan"

  variables = {
    name    = "IoT"
    vlan_id = 10
    subnet  = "192.168.10.1/25"
  }
}
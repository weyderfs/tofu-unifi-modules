# wlan

Creates a wireless network SSID on UniFi Network Controller, mapped to a specific VLAN network, with configurable frequency band, security protocol, and client isolation.

## Providers

| Name | Version |
|------|---------|
| unifi | >= 0.55.0 |

## Resources

| Name | Type |
|------|------|
| unifi_wlan.this | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| ssid | SSID name | `string` | n/a | yes |
| network_id | Network (VLAN) this SSID belongs to | `string` | n/a | yes |
| passphrase | WPA passphrase | `string` | n/a | yes |
| band | Frequency band: '24' or '5' | `string` | n/a | yes |
| wpa3_support | Enable WPA3-SAE support | `bool` | `false` | no |
| wpa2_support | Enable WPA2 fallback | `bool` | `true` | no |
| client_isolation | Prevent client-to-client communication | `bool` | `false` | no |
| ap_group_ids | AP group IDs | `list(string)` | `["all"]` | no |

## Outputs

| Name | Description |
|------|-------------|
| wlan_id | The WLAN resource ID |
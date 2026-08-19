# wlan

Cria um SSID no UniFi Network Controller, mapeado a uma rede (VLAN), com banda, segurança e isolamento configuráveis. Segurança é sempre `wpapsk` (PSK); WPA3 é ligado via `wpa3_support`/`wpa3_transition` (misto WPA3+WPA2).

## Providers

| Name | Version |
|------|---------|
| unifi | >= 0.55.0 |

## Resources

| Name | Type |
|------|------|
| unifi_ap_group.default | data source |
| unifi_client_qos_rate.default | data source |
| unifi_wlan.this | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| ssid | SSID name | `string` | n/a | yes |
| network_id | ID da rede (VLAN) deste SSID | `string` | n/a | yes |
| band | Banda: '24' (2.4 GHz) ou '5' (5 GHz) | `string` | n/a | yes |
| passphrase | WPA passphrase | `string` | n/a | yes |
| wpa3_support | Habilita WPA3-SAE (misto WPA3+WPA2) | `bool` | `false` | no |
| client_isolation | Impede comunicação entre clientes | `bool` | `false` | no |
| ap_group_name | AP group que recebe o SSID | `string` | `"Default"` | no |
| user_group_name | User group (QoS) do SSID | `string` | `"Default"` | no |

## Outputs

| Name | Description |
|------|-------------|
| wlan_id | The WLAN resource ID |
| ssid | SSID name |

# wlan

Pass-through do resource `unifi_wlan` (provider `ubiquiti-community/unifi` v0.70.2). Expõe o schema completo via variável `wlan`; campos não informados ficam com o default do provider ou o valor atual do controller (import).

## Providers

| Name | Version |
|------|---------|
| unifi | >= 0.70.0 |

## Resources

| Name | Type |
|------|------|
| unifi_ap_group.default | data source (fallback quando `wlan.ap_group` é null) |
| unifi_client_qos_rate.default | data source (fallback quando `wlan.user_group_id` é null) |
| unifi_wlan.this | resource |

## Inputs

| Name | Description | Type | Required |
|------|-------------|------|:--------:|
| wlan.name | SSID | `string` | yes |
| wlan.security | Tipo de segurança (`wpapsk`, `open`, `wpaeap`, ...) | `string` | yes |
| wlan.user_group_id | ID do user group (QoS). Se null, usa `user_group_name` | `string` | no |
| wlan.user_group_name | Nome do user group para lookup quando `user_group_id` é null | `string` | no |
| wlan.ap_group | `{ ids = set(string), mode = string }`. Se null, usa `ap_group_name` | `object` | no |
| wlan.ap_group_name | Nome do AP group para lookup quando `ap_group` é null | `string` | no |
| wlan.network_id | ID da rede/VLAN | `string` | no |
| wlan.passphrase | WPA passphrase | `string` (sensitive) | no |
| wlan.passphrase_wo / passphrase_wo_version | Passphrase write-only | `string`/`number` | no |
| wlan.pmf_mode | Protected Management Frames | `string` | no |
| wlan.wpa | `{ mode, enc }` | `object` | no |
| wlan.wpa3 | `{ support, transition, fast_roaming, enhanced_192 }` | `object` | no |
| wlan.wlan_band / wlan_bands | Banda (`2g`, `5g`, `both`) / lista | `string`/`set(string)` | no |
| wlan.vlan / vlan_enabled | VLAN e tagging | `number`/`bool` | no |
| wlan.enabled / hide_ssid / is_guest / l2_isolation | Flags do SSID | `bool` | no |
| wlan.bss_transition / fast_roaming_enabled / uapsd / proxy_arp / no2ghz_oui | Roaming e otimizações | `bool` | no |
| wlan.mlo_enabled / multicast_enhance / enhanced_iot / iapp_enabled | Recursos avançados | `bool` | no |
| wlan.group_rekey | Group rekey (s) | `number` | no |
| wlan.dtim_mode / dtim_ng / dtim_na / dtim_6e | DTIM | `string`/`number` | no |
| wlan.minimum_data_rate_2g_kbps / 5g_kbps / minrate_setting_preference | Data rates | `number`/`string` | no |
| wlan.nas_identifier_type / hotspot2conf_enabled / bandsteering_mode / bc_filter_list | RADIUS/hotspot/filtro broadcast | `string`/`bool`/`set(string)` | no |
| wlan.mac_filter | `{ enabled, list, policy }` | `object` | no |
| wlan.radius | `{ mac_auth_enabled, profile_id }` | `object` | no |
| wlan.private_preshared_keys_enabled | PPSK habilitado | `bool` | no |
| wlan.private_preshared_keys | Lista `{ password, network_id }` | `list(object)` | no |
| wlan.roaming_assistant_6e / roaming_assistant_na | `{ enabled, rssi }` | `object` | no |
| wlan.schedule | Lista `{ name, day_of_week, duration, start = { hour, minute } }` | `list(object)` | no |
| wlan.site | Site do controller | `string` | no |
| wlan.timeouts | `{ create, update, read, delete }` | `object` | no |

## Outputs

| Name | Description |
|------|-------------|
| wlan_id | ID do resource `unifi_wlan` |
| ssid | Nome do SSID |

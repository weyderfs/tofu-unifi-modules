# network

Creates a corporate LAN network in UniFi Network Controller with a specific VLAN ID. DHCP is disabled by default as it is handled by MikroTik.

## Providers

| Name | Version |
|------|---------|
| unifi | >= 0.55.0 |

## Resources

| Name | Type |
|------|------|
| unifi_network.this | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name | Network name in UniFi Controller | `string` | n/a | yes |
| vlan_id | VLAN ID | `number` | n/a | yes |
| subnet | Subnet in CIDR notation | `string` | n/a | yes |
| dhcp_enabled | Enable UniFi DHCP | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| network_id | UniFi network resource ID |
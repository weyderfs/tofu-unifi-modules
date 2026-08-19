# network

Cria uma rede VLAN-only no UniFi Network Controller com gateway de terceiros (MikroTik). O UniFi não gerencia DHCP nem roteamento — apenas o VLAN ID, subnet e DHCP guarding apontando pro gateway MikroTik.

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
| subnet | Gateway IP + prefix em CIDR (host = gateway MikroTik). Ex.: 192.168.20.1/28 | `string` | n/a | yes |
| dhcp_guarding_servers | Servidores DHCP autorizados (MikroTik). Default: gateway do subnet | `list(string)` | `null` | no |

## Outputs

| Name | Description |
|------|-------------|
| network_id | UniFi network resource ID |
| gateway | IP do gateway da rede |
| subnet | Subnet da rede em CIDR |

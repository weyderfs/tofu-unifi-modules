output "network_id" {
  description = "UniFi network resource ID"
  value       = unifi_network.this.id
}

output "gateway" {
  description = "IP do gateway da rede (host do subnet)"
  value       = local.gateway_ip
}

output "subnet" {
  description = "Subnet da rede em CIDR"
  value       = unifi_network.this.subnet
}
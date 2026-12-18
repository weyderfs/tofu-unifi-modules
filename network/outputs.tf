output "network_id" {
  description = "UniFi network resource ID"
  value       = unifi_network.this.id
}

output "subnet" {
  description = "Subnet da rede em CIDR"
  value       = unifi_network.this.subnet
}
output "wlan_id" {
  description = "The WLAN resource ID"
  value       = unifi_wlan.this.id
}

output "ssid" {
  description = "SSID name"
  value       = unifi_wlan.this.name
}
output "fqdn" {
  value = azurerm_container_app.this.ingress[0].fqdn
}

output "app_name" {
  value = azurerm_container_app.this.name
}

output "id" {
  value = azurerm_container_app.this.id
}

output "custom_domain_verification_id" {
  value     = azurerm_container_app.this.custom_domain_verification_id
  sensitive = true
}
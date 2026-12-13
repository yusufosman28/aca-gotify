output "id" {
  value = azurerm_key_vault.this.id
}

output "deployer_role_id" {
  value = azurerm_role_assignment.deployer_secrets_officer.id
}

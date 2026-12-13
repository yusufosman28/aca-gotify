output "id" {
  value = azurerm_key_vault.this.id
}

output "secrets_officer_role_ids" {
  value = { for name, ra in azurerm_role_assignment.secrets_officer : name => ra.id }
}

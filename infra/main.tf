locals {
  name = "aca-gotify"
  tags = {
    project    = "aca-gotify"
    managed_by = "terraform"
  }
}

resource "azurerm_resource_group" "this" {
  name     = "rg-${local.name}"
  location = var.location
  tags     = local.tags
}

module "network" {
  source              = "./modules/network"
  name                = local.name
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  address_space       = ["10.0.0.0/16"]
  aca_subnet_prefix   = "10.0.0.0/27"
  tags                = local.tags
}

module "registry" {
  source              = "./modules/registry"
  name                = var.acr_name
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  tags                = local.tags
}

module "monitoring" {
  source              = "./modules/monitoring"
  name                = local.name
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  tags                = local.tags
}

module "keyvault" {
  source              = "./modules/keyvault"
  name                = var.key_vault_name
  location            = var.location
  resource_group_name = azurerm_resource_group.this.name
  tags                = local.tags
  secrets_officer_ids = var.key_vault_secrets_officer_ids
}

resource "random_password" "gotify_admin" {
  length  = 24
  special = true
}

resource "azurerm_key_vault_secret" "gotify_admin" {
  name         = "gotify-admin-pass"
  value        = random_password.gotify_admin.result
  key_vault_id = module.keyvault.id
  depends_on   = [module.keyvault]
}

module "container_app" {
  source                     = "./modules/container-app"
  name                       = local.name
  location                   = var.location
  resource_group_name        = azurerm_resource_group.this.name
  subnet_id                  = module.network.aca_subnet_id
  log_analytics_workspace_id = module.monitoring.id
  acr_id                     = module.registry.id
  acr_login_server           = module.registry.login_server
  key_vault_id               = module.keyvault.id
  admin_password_secret_id   = azurerm_key_vault_secret.gotify_admin.versionless_id
  image                      = "${module.registry.login_server}/gotify:${var.image_tag}"
  target_port                = 8080
  tags                       = local.tags
}

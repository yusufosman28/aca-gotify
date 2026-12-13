terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "sttfstateyusuf01"
    container_name       = "tfstate"
    key                  = "aca-gotify.tfstate"
    use_azuread_auth     = true
  }
}

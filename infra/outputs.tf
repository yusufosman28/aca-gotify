output "app_url" {
  value = "https://${module.container_app.fqdn}"
}

output "acr_login_server" {
  value = module.registry.login_server
}

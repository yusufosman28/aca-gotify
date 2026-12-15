resource "cloudflare_dns_record" "app_cname" {
  zone_id = var.cloudflare_zone_id
  name    = var.custom_domain
  type    = "CNAME"
  content = module.container_app.fqdn
  ttl     = 1
  proxied = false
}

resource "cloudflare_dns_record" "app_verification" {
  zone_id = var.cloudflare_zone_id
  name    = "asuid.${var.custom_domain}"
  type    = "TXT"
  content = module.container_app.custom_domain_verification_id
  ttl     = 1
}

resource "azurerm_container_app_custom_domain" "app" {
  name             = var.custom_domain
  container_app_id = module.container_app.id

  lifecycle {
    ignore_changes = [certificate_binding_type, container_app_environment_certificate_id]
  }

  depends_on = [time_sleep.wait_for_dns]
}
resource "time_sleep" "wait_for_dns" {
  depends_on = [
    cloudflare_dns_record.app_cname,
    cloudflare_dns_record.app_verification
  ]
  create_duration = "60s"
}

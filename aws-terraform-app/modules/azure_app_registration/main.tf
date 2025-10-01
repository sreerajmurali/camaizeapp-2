resource "azuread_application" "app_registration" {
  display_name = var.app_name
  identifier_uris = [var.identifier_uri]
  reply_urls = var.reply_urls
  available_to_other_tenants = false
  oauth2_allow_implicit_flow = true
}

resource "azuread_service_principal" "service_principal" {
  application_id = azuread_application.app_registration.application_id
}

resource "azuread_application_password" "app_password" {
  application_object_id = azuread_application.app_registration.id
  end_date = var.password_end_date
  display_name = var.password_display_name
}

output "application_id" {
  value = azuread_application.app_registration.application_id
}

output "service_principal_id" {
  value = azuread_service_principal.service_principal.id
}
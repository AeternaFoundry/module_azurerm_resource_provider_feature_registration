resource "azurerm_resource_provider_feature_registration" "resource_provider_feature_registrations" {
  for_each = var.resource_provider_feature_registrations

  name          = each.value.name
  provider_name = each.value.provider_name

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}


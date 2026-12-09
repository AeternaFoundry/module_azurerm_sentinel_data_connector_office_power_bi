resource "azurerm_sentinel_data_connector_office_power_bi" "sentinel_data_connector_office_power_bis" {
  for_each = var.sentinel_data_connector_office_power_bis

  log_analytics_workspace_id = each.value.log_analytics_workspace_id
  name                       = each.value.name
  tenant_id                  = each.value.tenant_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}


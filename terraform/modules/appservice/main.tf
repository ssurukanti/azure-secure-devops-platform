resource "azurerm_service_plan" "main" {
  name                = var.service_plan_name
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = var.os_type
  sku_name            = var.sku_name
  tags                = var.tags
}

resource "azurerm_linux_web_app" "main" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.main.id
  https_only          = var.https_only

  app_settings = var.app_insights_connection_string == null ? {} : {
    APPLICATIONINSIGHTS_CONNECTION_STRING = var.app_insights_connection_string
    APPINSIGHTS_INSTRUMENTATIONKEY        = var.app_insights_instrumentation_key
  }

  site_config {
    minimum_tls_version = var.minimum_tls_version
    # Only Front Door should reach this app. See docs/security.md
    # for the x-fdid header restriction pattern.
  }

  tags = var.tags
}

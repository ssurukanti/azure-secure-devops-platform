resource "azurerm_resource_group" "main" {
  name     = "${var.resource_group_name_prefix}${local.name}"
  location = var.location
  tags     = var.tags
}

module "vnet" {
  source                         = "../modules/vnet"
  name                           = var.vnet.name
  location                       = var.location
  resource_group_name            = azurerm_resource_group.main.name
  address_space                  = var.vnet.address_space
  aks_subnet_name                = var.vnet.aks_subnet_name
  aks_subnet_address_prefixes    = var.vnet.aks_subnet_address_prefixes
  apps_subnet_name               = var.vnet.apps_subnet_name
  apps_subnet_address_prefixes   = var.vnet.apps_subnet_address_prefixes
  apps_subnet_delegation_name    = var.vnet.apps_subnet_delegation_name
  apps_subnet_delegation_service = var.vnet.apps_subnet_delegation_service
  apps_subnet_delegation_actions = var.vnet.apps_subnet_delegation_actions
  tags                           = var.tags
}

module "log_analytics" {
  source              = "../modules/log-analytics"
  name                = var.log_analytics.name
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  sku                 = var.log_analytics.sku
  retention_in_days   = var.log_analytics.retention_in_days
  tags                = var.tags
}

module "key_vault" {
  source                     = "../modules/keyvault"
  name                       = var.key_vault.name
  location                   = var.location
  resource_group_name        = azurerm_resource_group.main.name
  sku_name                   = var.key_vault.sku_name
  soft_delete_retention_days = var.key_vault.soft_delete_retention_days
  purge_protection_enabled   = var.key_vault.purge_protection_enabled
  enable_rbac_authorization  = var.key_vault.enable_rbac_authorization
  tags                       = var.tags
}

module "aks" {
  source              = "../modules/aks"
  name                = var.aks.name
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  node_count          = var.aks_node_count
  node_size           = var.aks_node_size
  dns_prefix          = var.aks.dns_prefix
  node_pool_name      = var.aks.node_pool_name
  identity_type       = var.aks.identity_type
  subnet_id           = module.vnet.aks_subnet_id
  log_analytics_id    = module.log_analytics.workspace_id
  tags                = var.tags
}

module "app_insights" {
  source              = "../modules/appinsights"
  name                = var.app_insights.name
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  log_analytics_id    = module.log_analytics.workspace_id
  application_type    = var.app_insights.application_type
  tags                = var.tags
}

module "app_service" {
  source                             = "../modules/appservice"
  name                               = var.app_service.name
  location                           = var.location
  resource_group_name                = azurerm_resource_group.main.name
  service_plan_name                  = var.app_service.service_plan_name
  os_type                            = var.app_service.os_type
  sku_name                           = var.app_service.sku_name
  https_only                         = var.app_service.https_only
  minimum_tls_version                = var.app_service.minimum_tls_version
  app_insights_connection_string   = module.app_insights.connection_string
  app_insights_instrumentation_key = module.app_insights.instrumentation_key
  tags                             = var.tags
}

module "front_door" {
  source                                    = "../modules/frontdoor"
  name                                      = var.front_door.name
  resource_group_name                       = azurerm_resource_group.main.name
  app_service_host                          = module.app_service.default_hostname
  sku_name                                  = var.front_door.sku_name
  endpoint_name                             = var.front_door.endpoint_name
  origin_group_name                         = var.front_door.origin_group_name
  load_balancing_sample_size                = var.front_door.load_balancing_sample_size
  load_balancing_successful_samples_required = var.front_door.load_balancing_successful_samples_required
  origin_name                               = var.front_door.origin_name
  http_port                                 = var.front_door.http_port
  https_port                                = var.front_door.https_port
  certificate_name_check_enabled            = var.front_door.certificate_name_check_enabled
  route_name                                = var.front_door.route_name
  patterns_to_match                         = var.front_door.patterns_to_match
  supported_protocols                       = var.front_door.supported_protocols
  https_redirect_enabled                    = var.front_door.https_redirect_enabled
  rule_set_ids                              = var.front_door.rule_set_ids
  tags                                      = var.tags
}

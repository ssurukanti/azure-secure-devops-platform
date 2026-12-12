variable "project" {
  description = "Short project name used in resource naming."
  type        = string
  default     = "secure-platform"
}

variable "environment" {
  description = "Environment name: dev, qa, or prod."
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region."
  type        = string
  default     = "Central US"
}

variable "resource_group_name_prefix" {
  description = "Prefix used for the resource group name."
  type        = string
  default     = "rg-"
}

variable "aks_node_count" {
  description = "AKS system node pool size (keep small for a demo)."
  type        = number
  default     = 2
}

variable "aks_node_size" {
  description = "AKS node VM size."
  type        = string
  default     = "Standard_B2s"
}

variable "log_analytics" {
  type = object({
    name              = string
    sku               = string
    retention_in_days = number
  })
}

variable "vnet" {
  type = object({
    name                           = string
    address_space                  = list(string)
    aks_subnet_name                = string
    aks_subnet_address_prefixes    = list(string)
    apps_subnet_name               = string
    apps_subnet_address_prefixes   = list(string)
    apps_subnet_delegation_name    = string
    apps_subnet_delegation_service = string
    apps_subnet_delegation_actions = list(string)
  })
}

variable "key_vault" {
  type = object({
    name                       = string
    sku_name                   = string
    soft_delete_retention_days = number
    purge_protection_enabled   = bool
    enable_rbac_authorization  = bool
  })
}

variable "aks" {
  type = object({
    name           = string
    dns_prefix     = string
    node_pool_name = string
    identity_type  = string
  })
}

variable "app_insights" {
  type = object({
    name             = string
    application_type = string
  })
}

variable "app_service" {
  type = object({
    name                = string
    service_plan_name   = string
    os_type             = string
    sku_name            = string
    https_only          = bool
    minimum_tls_version = string
  })
}

variable "front_door" {
  type = object({
    name                                       = string
    sku_name                                   = string
    endpoint_name                              = string
    origin_group_name                          = string
    load_balancing_sample_size                 = number
    load_balancing_successful_samples_required = number
    origin_name                                = string
    http_port                                  = number
    https_port                                 = number
    certificate_name_check_enabled             = bool
    route_name                                 = string
    patterns_to_match                          = list(string)
    supported_protocols                        = list(string)
    https_redirect_enabled                     = bool
    rule_set_ids                               = list(string)
  })
}

variable "tags" {
  description = "Common tags for all resources."
  type        = map(string)
  default = {
    project     = "azure-secure-devops-platform"
    environment = "dev"
    managed_by  = "terraform"
  }
}

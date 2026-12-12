variable "name" {
  type = string
}

variable "service_plan_name" {
  type = string
}

variable "os_type" {
  type = string
}

variable "sku_name" {
  type = string
}

variable "https_only" {
  type = bool
}

variable "minimum_tls_version" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "tags" {
  type = map(string)
}

variable "app_insights_connection_string" {
  type    = string
  default = null
}

variable "app_insights_instrumentation_key" {
  type    = string
  default = null
}

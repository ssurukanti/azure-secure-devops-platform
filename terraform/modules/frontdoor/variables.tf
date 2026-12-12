variable "name" {
  type = string
}

variable "sku_name" {
  type = string
}

variable "endpoint_name" {
  type = string
}

variable "origin_group_name" {
  type = string
}

variable "load_balancing_sample_size" {
  type = number
}

variable "load_balancing_successful_samples_required" {
  type = number
}

variable "origin_name" {
  type = string
}

variable "http_port" {
  type = number
}

variable "https_port" {
  type = number
}

variable "certificate_name_check_enabled" {
  type = bool
}

variable "route_name" {
  type = string
}

variable "patterns_to_match" {
  type = list(string)
}

variable "supported_protocols" {
  type = list(string)
}

variable "https_redirect_enabled" {
  type = bool
}

variable "rule_set_ids" {
  type = list(string)
}

variable "resource_group_name" {
  type = string
}

variable "app_service_host" {
  type = string
}

variable "tags" {
  type = map(string)
}

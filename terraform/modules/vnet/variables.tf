variable "name" {
  type = string
}

variable "address_space" {
  type = list(string)
}

variable "aks_subnet_name" {
  type = string
}

variable "aks_subnet_address_prefixes" {
  type = list(string)
}

variable "apps_subnet_name" {
  type = string
}

variable "apps_subnet_address_prefixes" {
  type = list(string)
}

variable "apps_subnet_delegation_name" {
  type = string
}

variable "apps_subnet_delegation_service" {
  type = string
}

variable "apps_subnet_delegation_actions" {
  type = list(string)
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

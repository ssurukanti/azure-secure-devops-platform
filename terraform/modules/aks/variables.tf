variable "name" {
  type = string
}

variable "dns_prefix" {
  type = string
}

variable "node_pool_name" {
  type = string
}

variable "identity_type" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "node_count" {
  type = number
}

variable "node_size" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "log_analytics_id" {
  type = string
}

variable "tags" {
  type = map(string)
}

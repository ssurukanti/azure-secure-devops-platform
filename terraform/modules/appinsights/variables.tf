variable "name" {
  type = string
}

variable "application_type" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "log_analytics_id" {
  type = string
}

variable "tags" {
  type = map(string)
}

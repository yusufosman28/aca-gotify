variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "log_analytics_workspace_id" {
  type = string
}

variable "acr_id" {
  type = string
}

variable "acr_login_server" {
  type = string
}

variable "key_vault_id" {
  type = string
}

variable "admin_password_secret_id" {
  type = string
}

variable "image" {
  type = string
}

variable "target_port" {
  type = number
}

variable "tags" {
  type    = map(string)
  default = {}
}

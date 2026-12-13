variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "secrets_officer_ids" {
  description = "Who can manage secrets in this vault: name => Entra object ID"
  type        = map(string)
}
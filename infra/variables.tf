variable "location" {
  type    = string
  default = "uksouth"
}

variable "acr_name" {
  type    = string
  default = "acagotifyyusuf"
}

variable "key_vault_name" {
  type    = string
  default = "kv-acagotify-yusuf"
}

variable "image_tag" {
  type    = string
  default = "v1"
}

variable "key_vault_secrets_officer_ids" {
  description = "Key Vault Secrets Officers: name => Entra object ID"
  type        = map(string)
  default = {
    yusuf    = "9affe8bf-28ea-4d95-9669-db1fb3d8f705"
    pipeline = "3ade1e09-349f-4bf9-b7f7-a6841151ac97"
  }
}
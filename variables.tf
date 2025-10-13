# Localisation des ressources
variable "location" {
  type    = string
  default = "Canada Central"
}

# Préfixe personnalisé pour nommer les ressources
variable "prefix" {
  type = string
}

# Identifiants Azure pour le provider
variable "client_id" {
  type      = string
  sensitive = true
}

variable "client_secret" {
  type      = string
  sensitive = true
}

variable "tenant_id" {
  type = string
}

variable "subscription_id" {
  type = string
}

# Informations pour la machine virtuelle
variable "computer_name" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}

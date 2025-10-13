terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "Poly-Pipeline"  # Ton organisation Terraform Cloud
    workspaces {
      name = "CR460"  # Ton workspace Terraform Cloud
    }
  }
}
provider "azurerm" {
  features = {}
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
  subscription_id = var.subscription_id
}
 

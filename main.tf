terraform {

  required_version = ">= 1.6.0"

  required_providers {

    azurerm = {

      source  = "hashicorp/azurerm"

      version = "~> 3.112"

    }

    random = {

      source  = "hashicorp/random"

      version = "~> 3.6"

    }

  }
 
  # ↓ Laisse ce bloc si tu utilises Terraform Cloud (sinon supprime-le pour ADO)

  cloud {

    organization = "Terraformcr4602025"   # ← ton org TF Cloud

    workspaces { name = "TPCR460" }       # ← ton workspace TF Cloud

  }

}
 
provider "azurerm" { features {} }

provider "random" {}
 
resource "random_pet" "suffix" {

  length = 2

}
 
resource "azurerm_resource_group" "rg" {

  name     = "rg-tpcr460-${random_pet.suffix.id}"

  location = "canadacentral"              # change si besoin (francecentral, westeurope…)

  tags = {

    owner = "Amar"

    environment = "lab"

  }

}
 
output "rg_name" {

  value = azurerm_resource_group.rg.name

}

 

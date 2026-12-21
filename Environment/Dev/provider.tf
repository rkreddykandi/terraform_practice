terraform {
  required_version = ">= 1.17.3" #optional line to specify the minimum version of terraform required to run this configuration

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
}

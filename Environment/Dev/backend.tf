/*terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "tfstateprod001"
    container_name       = "tfstate"
    key                  = "prod/terraform.tfstate"
    use_oidc             = true
    use_azuread_auth     = true
  }
}*/

terraform {
  backend "azurerm" {
    resource_group_name  = "rg2"
    storage_account_name = "stgdevtfstate01"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}


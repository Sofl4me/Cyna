terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.27.0" # ou plus récent
    }
  }

  required_version = ">= 1.3.0"
}

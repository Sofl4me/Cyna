# Provider principal
# az account set --subscription 906aea49-6c14-451e-926d-4e0d3738700d
provider "azurerm" {
  features {}
  subscription_id = "906aea49-6c14-451e-926d-4e0d3738700d"
  #skip_provider_registration = true
  use_cli = true
}

# Cluster AKS
# Cette section crée un cluster AKS dans le groupe de ressources spécifié
resource "azurerm_resource_group" "aks_rg" {
  provider = azurerm
  name     = "aks-cluster-rg"
  location = var.location
}

resource "azurerm_kubernetes_cluster" "aks_cluster" {
  name                = "aks-cyna-cluster"
  location            = var.location
  resource_group_name = azurerm_resource_group.aks_rg.name
  dns_prefix          = "aks-cyna"

  default_node_pool {
    name       = "nodepool"
    node_count = 2
    vm_size    = "Standard_B2s"  # Taille modifiable
  }

  identity {
    type = "SystemAssigned"
  }

  kubernetes_version = "1.31.7" # À adapter selon les versions disponibles

  tags = {
    environment = "dev"
  }
}
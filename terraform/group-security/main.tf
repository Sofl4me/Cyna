provider "azurerm" {
  alias           = "infra"
  subscription_id = "e0ee77ea-ee4a-46c5-9cf5-7e8f81fd6bc7"
  features {}
  use_cli = true
}

resource "azurerm_resource_group" "ldap_rg" {
  provider = azurerm.infra
  name     = "Group-Security"
  location = var.location
}

resource "azurerm_virtual_network" "ldap_vnet" {
  provider            = azurerm.infra
  name                = "${var.vm_name}-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name
}

resource "azurerm_subnet" "ldap_subnet" {
  provider             = azurerm.infra
  name                 = "${var.vm_name}-subnet"
  resource_group_name  = azurerm_resource_group.ldap_rg.name
  virtual_network_name = azurerm_virtual_network.ldap_vnet.name
  address_prefixes     = ["10.0.1.0/24"]
}

resource "azurerm_public_ip" "ldap_ip" {
  provider            = azurerm.infra
  name                = "${var.vm_name}-ip"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name
  allocation_method   = "Static"
}

resource "azurerm_network_security_group" "ldap_nsg" {
  provider            = azurerm.infra
  name                = "ldap-nsg"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name

  security_rule {
    name                       = "AllowSSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "636"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "ldap_nsg_assoc" {
  provider                  = azurerm.infra
  subnet_id                 = azurerm_subnet.ldap_subnet.id
  network_security_group_id = azurerm_network_security_group.ldap_nsg.id
}

resource "azurerm_network_interface" "ldap_nic" {
  provider            = azurerm.infra
  name                = "${var.vm_name}-nic"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.ldap_subnet.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.1.4"
    public_ip_address_id          = azurerm_public_ip.ldap_ip.id
  }
}

resource "azurerm_linux_virtual_machine" "ldap_vm" {
  provider                        = azurerm.infra
  name                            = var.vm_name
  location                        = var.location
  resource_group_name             = azurerm_resource_group.ldap_rg.name
  size                            = "Standard_B1s"
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.ldap_nic.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "${var.vm_name}-osdisk"
  }

  source_image_reference {
    publisher = "Debian"
    offer     = "debian-12"
    sku       = "12"
    version   = "latest"
  }

  tags = {
    environment = "ldap"
  }
}

# VPN

resource "azurerm_subnet" "vpn_subnet" {
  provider             = azurerm.infra
  name                 = "vpn-subnet"
  resource_group_name  = azurerm_resource_group.ldap_rg.name
  virtual_network_name = azurerm_virtual_network.ldap_vnet.name
  address_prefixes     = ["10.0.2.0/24"]
}

resource "azurerm_public_ip" "vpn_ip" {
  provider            = azurerm.infra
  name                = "vpn-ip"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name
  allocation_method   = "Static"
}

resource "azurerm_network_interface" "vpn_nic" {
  provider            = azurerm.infra
  name                = "vpn-nic"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.vpn_subnet.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.2.4"
    public_ip_address_id          = azurerm_public_ip.vpn_ip.id
  }
}

resource "azurerm_network_security_group" "vpn_nsg" {
  provider            = azurerm.infra
  name                = "vpn-nsg"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name

  security_rule {
    name                       = "AllowSSH"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "51100"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# Association NSG <-> Subnet
resource "azurerm_subnet_network_security_group_association" "vpn_nsg_assoc" {
  provider                  = azurerm.infra
  subnet_id                 = azurerm_subnet.vpn_subnet.id
  network_security_group_id = azurerm_network_security_group.vpn_nsg.id
}

resource "azurerm_linux_virtual_machine" "vpn_vm" {
  provider                        = azurerm.infra
  name                            = "vm-vpn"
  location                        = var.location
  resource_group_name             = azurerm_resource_group.ldap_rg.name
  size                            = "Standard_B1ls"
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.vpn_nic.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "vm-vpn-osdisk"
  }

  source_image_reference {
    publisher = "Debian"
    offer     = "debian-12"
    sku       = "12"
    version   = "latest"
  }

  tags = {
    environment = "vpn"
  }
}

#Harbor

# Subnet Harbor
resource "azurerm_subnet" "harbor_subnet" {
  provider             = azurerm.infra
  name                 = "harbor-subnet"
  resource_group_name  = azurerm_resource_group.ldap_rg.name
  virtual_network_name = azurerm_virtual_network.ldap_vnet.name
  address_prefixes     = ["10.0.3.0/24"]
}

# IP publique Harbor
resource "azurerm_public_ip" "harbor_ip" {
  provider            = azurerm.infra
  name                = "harbor-ip"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name
  allocation_method   = "Static"
  sku                 = "Basic"
}

# NSG Harbor (SSH autorisé)
resource "azurerm_network_security_group" "harbor_nsg" {
  provider            = azurerm.infra
  name                = "harbor-nsg"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name

    security_rule {
    name                       = "AllowHTTP"
    priority                   = 1011
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "8080"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

    security_rule {
    name                       = "AllowHTTPS"
    priority                   = 1021
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "443"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

# Interface réseau Harbor
resource "azurerm_network_interface" "harbor_nic" {
  provider            = azurerm.infra
  name                = "harbor-nic"
  location            = var.location
  resource_group_name = azurerm_resource_group.ldap_rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.harbor_subnet.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.3.4"
    public_ip_address_id          = azurerm_public_ip.harbor_ip.id
  }
}

# Association NSG <-> Subnet
resource "azurerm_subnet_network_security_group_association" "harbor_nsg_assoc" {
  provider                  = azurerm.infra
  subnet_id                 = azurerm_subnet.harbor_subnet.id
  network_security_group_id = azurerm_network_security_group.harbor_nsg.id
}

# VM Harbor
resource "azurerm_linux_virtual_machine" "harbor_vm" {
  provider                        = azurerm.infra
  name                            = "vm-harbor"
  location                        = var.location
  resource_group_name             = azurerm_resource_group.ldap_rg.name
  size                            = "Standard_B1s"
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.harbor_nic.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "vm-harbor-osdisk"
  }

  source_image_reference {
    publisher = "Debian"
    offer     = "debian-12"
    sku       = "12"
    version   = "latest"
  }

  tags = {
    environment = "harbor"
  }
}

# provider "azurerm" {
#   alias           = "aks"
#   subscription_id = "906aea49-6c14-451e-926d-4e0d3738700d"
#   features {}
#   use_cli = true
# }

###########################
# INFRA LDAP + VPN + Harbor (infra)
###########################


#######################
# AKS (provider.aks)
#######################

# resource "azurerm_resource_group" "aks_rg" {
#   provider = azurerm.aks
#   name     = "aks-cluster-rg"
#   location = var.location
# }

# resource "azurerm_kubernetes_cluster" "aks_cluster" {
#   provider            = azurerm.aks
#   name                = "aks-cyna-cluster"
#   location            = var.location
#   resource_group_name = azurerm_resource_group.aks_rg.name
#   dns_prefix          = "aks-cyna"

#   default_node_pool {
#     name       = "nodepool"
#     node_count = 2
#     vm_size    = "Standard_B2s"
#   }

#   identity {
#     type = "SystemAssigned"
#   }

#   kubernetes_version = "1.31.7"

#   tags = {
#     environment = "dev"
#   }
# }

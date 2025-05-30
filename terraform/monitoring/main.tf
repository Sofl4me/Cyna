# Provider monitoring
provider "azurerm" {
  alias           = "monitor"
  subscription_id = "7c50bb30-c506-447e-beb8-f27e479c2ed1"
  features {}
  use_cli = true
}

# VM monitoring
resource "azurerm_resource_group" "monitoring_rg" {
  provider = azurerm.monitor
  name     = "monitoring-rg"
  location = var.location
}

resource "azurerm_virtual_network" "monitoring_vnet" {
  provider            = azurerm.monitor
  name                = "monitoring-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = var.location
  resource_group_name = azurerm_resource_group.monitoring_rg.name
}

resource "azurerm_subnet" "monitoring_subnet" {
  provider             = azurerm.monitor
  name                 = "monitoring-subnet"
  resource_group_name  = azurerm_resource_group.monitoring_rg.name
  virtual_network_name = azurerm_virtual_network.monitoring_vnet.name
  address_prefixes     = ["10.0.3.0/24"]
}

resource "azurerm_network_security_group" "monitoring_nsg" {
  provider            = azurerm.monitor
  name                = "monitoring-nsg"
  location            = var.location
  resource_group_name = azurerm_resource_group.monitoring_rg.name

  security_rule {
    name                       = "Allow-prometheus"
    priority                   = 1001
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "9090"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "AllowAnyCustom8080Inbound"
    priority                   = 1011
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "8086"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

  security_rule {
    name                       = "AllowAnyCustom3000Inbound"
    priority                   = 1021
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "3000"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_subnet_network_security_group_association" "monitoring_nsg_assoc" {
  provider                  = azurerm.monitor
  subnet_id                = azurerm_subnet.monitoring_subnet.id
  network_security_group_id = azurerm_network_security_group.monitoring_nsg.id
}

resource "azurerm_public_ip" "monitoring_ip" {
  provider            = azurerm.monitor
  name                = "monitoring-ip"
  location            = var.location
  resource_group_name = azurerm_resource_group.monitoring_rg.name
  allocation_method   = "Static"
}

resource "azurerm_network_interface" "monitoring_nic" {
  provider            = azurerm.monitor
  name                = "monitoring-nic"
  location            = var.location
  resource_group_name = azurerm_resource_group.monitoring_rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.monitoring_subnet.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.3.4"
    public_ip_address_id          = azurerm_public_ip.monitoring_ip.id
  }
}

resource "azurerm_linux_virtual_machine" "monitoring_vm" {
  provider                        = azurerm.monitor
  name                            = "vm-monitoring"
  location                        = var.location
  resource_group_name             = azurerm_resource_group.monitoring_rg.name
  size                            = "Standard_A2_v2"
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.monitoring_nic.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "vm-monitoring-osdisk"
  }

  source_image_reference {
    publisher = "Debian"
    offer     = "debian-12"
    sku       = "12"
    version   = "latest"
  }

  tags = {
    environment = "monitoring"
  }
}

resource "azurerm_network_interface" "monitoring_nic_2" {
  provider            = azurerm.monitor
  name                = "monitoring-nic-2"
  location            = var.location
  resource_group_name = azurerm_resource_group.monitoring_rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.monitoring_subnet.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.3.5"
  }
}

resource "azurerm_linux_virtual_machine" "monitoring_vm_2" {
  provider                        = azurerm.monitor
  name                            = "vm-monitoring-2"
  location                        = var.location
  resource_group_name             = azurerm_resource_group.monitoring_rg.name
  size                            = "Standard_B1ls"
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.monitoring_nic_2.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "vm-monitoring-2-osdisk"
  }

  source_image_reference {
    publisher = "Debian"
    offer     = "debian-12"
    sku       = "12"
    version   = "latest"
  }

  tags = {
    environment = "monitoring"
  }
}

resource "azurerm_network_interface" "monitoring_nic_3" {
  provider            = azurerm.monitor
  name                = "monitoring-nic-3"
  location            = var.location
  resource_group_name = azurerm_resource_group.monitoring_rg.name

  ip_configuration {
    name                          = "ipconfig1"
    subnet_id                     = azurerm_subnet.monitoring_subnet.id
    private_ip_address_allocation = "Static"
    private_ip_address            = "10.0.3.6"
  }
}

resource "azurerm_linux_virtual_machine" "monitoring_vm_3" {
  provider                        = azurerm.monitor
  name                            = "vm-monitoring-3"
  location                        = var.location
  resource_group_name             = azurerm_resource_group.monitoring_rg.name
  size                            = "Standard_B1ls"
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = false
  network_interface_ids           = [azurerm_network_interface.monitoring_nic_3.id]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "vm-monitoring-3-osdisk"
  }

  source_image_reference {
    publisher = "Debian"
    offer     = "debian-12"
    sku       = "12"
    version   = "latest"
  }

  tags = {
    environment = "monitoring"
  }
}



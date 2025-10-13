# Groupe de ressources
resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-AmarSemsoum-rg"
  location = var.location
}
# Réseau virtuel
resource "azurerm_virtual_network" "Net" {
  name                = "${var.prefix}-AmarSemsoum-network"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
}
# Sous-réseau
resource "azurerm_subnet" "Sub" {
  name                 = "AmarSemsoum-Sub"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.Net.name
  address_prefixes     = ["10.0.2.0/24"]
}
# Interface réseau
resource "azurerm_network_interface" "Int" {
  name                = "${var.prefix}-AmarSemsoum-nic"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  ip_configuration {
    name                          = "AmarSemsoum-IP-Conf"
    subnet_id                     = azurerm_subnet.Sub.id
    private_ip_address_allocation = "Dynamic"
  }
}
# Machine virtuelle
resource "azurerm_virtual_machine" "VM" {
  name                  = "${var.prefix}-AmarSemsoum-vm"
  location              = azurerm_resource_group.rg.location
  resource_group_name   = azurerm_resource_group.rg.name
  network_interface_ids = [azurerm_network_interface.Int.id]
  vm_size               = "Standard_DS1_v2"
  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "AmarSemsoum-osdisk"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = var.computer_name
    admin_username = var.admin_username
    admin_password = var.admin_password
  }
}
# Container Docker
resource "azurerm_container_group" "container_rg" {
  name                = "${var.prefix}-AmarSemsoum-container"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type             = "Linux"
  container {
    name   = "hello-world"
    image  = "mcr.microsoft.com/azuredocs/aci-helloworld:latest"
    cpu    = "0.5"
    memory = "1.5"
    ports {
      port     = 443
      protocol = "TCP"
    }
  }
}
 

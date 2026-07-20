data "azurerm_subnet" "mysubnet" {
    for_each = var.nics
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_name
  resource_group_name  =each.value.resource_group_name
}
data "azurerm_public_ip" "mypip" {
    for_each = var.nics
  name                = each.value.public-ip_name
  resource_group_name =each.value.resource_group_name
}


resource "azurerm_network_interface" "mynic" {
    for_each = var.nics
  name                = each.value.nic-name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.mysubnet[each.key].id
    private_ip_address_allocation = "Dynamic"
public_ip_address_id = data.azurerm_public_ip.mypip[each.key].id
  }
}




resource "azurerm_linux_virtual_machine" "myvms" {
  for_each = var.nics
  name                = each.value.vm-name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.mynic[each.key].id,
  ]

  

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
   offer     = "0001-com-ubuntu-server-jammy"
  sku        = "22_04-lts"
    version   = "latest"
  }
}
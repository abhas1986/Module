resource "azurerm_public_ip" "mypip" {
    for_each = var.pips
  name                = each.value.pip-name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = "Static"
}
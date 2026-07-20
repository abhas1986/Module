module "azurerm_resource_group" {
  source = "../Child_module/azurerm_resource_group"
  rgs    = var.rgsparent
}

module "azurerm_virtual_network" {
  depends_on = [module.azurerm_resource_group]
  source     = "../Child_module/azure_virtual_network"
  vnets      = var.vnetsparent
}
module "azurerm_subnet" {
    depends_on = [ module.azurerm_virtual_network ]
  source=  "../Child_module/azurerm_subnet"
  subnets=var.subnetsparent
}
module "azurerm_public_ip" {
    depends_on = [ module.azurerm_resource_group ]
  source=  "../Child_module/azurerm_public_ip"
  pips=var.pipsparent
}
module "azurerm_virtual_machine" {
    depends_on = [ module.azurerm_subnet,module.azurerm_public_ip ]
  source=  "../Child_module/azurerm_virtual_machine"
  nics=var.nicsparent
}
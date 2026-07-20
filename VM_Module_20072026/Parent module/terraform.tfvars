rgsparent={
    rg1={
       resource_group_name= "arg"
        location= "centralindia"
    }
}

vnetsparent = {
vnet1={
name ="avnet"
location="centralindia"
resource_group_name = "arg"
address_space   =["10.1.0.0/16"]
}

}

 subnetsparent={
    subnet1 ={
            name                 = "asubnet"
            resource_group_name  = "arg"
            virtual_network_name = "avnet"
            address_prefixes     = ["10.1.1.0/24"]

    }
    subnet2 ={
            name                 = "bsubnet"
            resource_group_name  = "arg"
            virtual_network_name = "avnet"
            address_prefixes     = ["10.1.2.0/24"]
    }
}
pipsparent={
    pip1= {
     pip-name = "apip"
  resource_group_name = "arg"
  location            = "centralindia"
    }

    pip2= {
     pip-name = "bpip"
  resource_group_name = "arg"
  location            = "centralindia"
    }
}
nicsparent ={
    nic1={
    
  vm-name               = "avm"
 nic-name = "anic"
 resource_group_name = "arg"
  location            = "centralindia"
         subnet_name = "asubnet"
   virtual_name = "avnet"
  public-ip_name= "apip"
  size                = "Standard_D2s_v3"
  admin_username      = "devopsadmin"
  admin_password      = "devopsadmin@123"
            
        }
    
nic2={
    vm-name               = "bvm"
nic-name = "bnic"
 resource_group_name = "arg"
  location            = "centralindia"
         subnet_name = "bsubnet"
   virtual_name = "avnet"
  public-ip_name= "bpip"
  size                = "Standard_D2s_v3"
  admin_username      = "devopsadmin"
  admin_password      = "devopsadmin@123"
            
        }
    


}
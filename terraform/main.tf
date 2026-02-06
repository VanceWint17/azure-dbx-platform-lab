data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

resource "azurerm_databricks_workspace" "ws" {
  name                = var.workspace_name
  location            = var.location
  resource_group_name = data.azurerm_resource_group.rg.name
  sku                 = var.sku
  
  custom_parameters {
    no_public_ip = true
  }
  lifecycle {
    ignore_changes = [
      public_network_access_enabled
    ]
  }

}
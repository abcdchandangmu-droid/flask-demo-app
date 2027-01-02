resource "azurerm_resource_group" "devops_rg" {
  name     = "rg-flask-devops"
  location = "centralindia"
}

resource "azurerm_container_registry" "devops_acr" {
  name                = "acrflaskdevops2027"
  resource_group_name = azurerm_resource_group.devops_rg.name
  location            = azurerm_resource_group.devops_rg.location
  sku                 = "Basic"
  admin_enabled       = false

  tags = {
    project = "Flask-DevOps"
  }
}
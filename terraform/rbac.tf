resource "azurerm_role_assignment" "github_acr_push" {
  scope                = azurerm_container_registry.devops_acr.id
  role_definition_name = "AcrPush"
  principal_id         = "a7015312-d84d-4305-8f95-7694e1d01d80"

  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "aks_acr_pull" {
  scope                = azurerm_container_registry.devops_acr.id
  role_definition_name = "AcrPull"
  principal_id         = azurerm_kubernetes_cluster.devops_aks.kubelet_identity[0].object_id

  skip_service_principal_aad_check = true
}
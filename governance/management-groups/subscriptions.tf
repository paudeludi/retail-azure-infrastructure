resource "azurerm_management_group_subscription_association" "online" {
  for_each = var.workload_subscription_ids
  management_group_id = azurerm_management_group.landingzones["online"].id
  subscription_id = "/subscriptions/${each.value}"
}
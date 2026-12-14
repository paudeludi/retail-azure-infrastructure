data "azurerm_management_group" "online" {
  name = var.management_group_name
}

data "azurerm_policy_definition" "resource_locations" {
  display_name = "Allowed locations"
}

data "azurerm_policy_definition" "resource_group_locations" {
  display_name = "Allowed locations for resource groups"
}

resource "azurerm_management_group_policy_assignment" "resource_locations" {
  enforce              = var.enforce_policies
  display_name         = "RPR - Allowed resource locations"
  name                 = "rpr-resource-locations"
  policy_definition_id = data.azurerm_policy_definition.resource_locations.id
  management_group_id  = data.azurerm_management_group.online.id

  parameters = jsonencode({
    listOfAllowedLocations = {
      value = var.allowed_locations
    }
  })
}

resource "azurerm_management_group_policy_assignment" "resource_group_locations" {
  name                 = "rpr-rg-locations"
  display_name         = "RPR - Allowed resource group locations"
  management_group_id  = data.azurerm_management_group.online.id
  policy_definition_id = data.azurerm_policy_definition.resource_group_locations.id

  enforce = var.enforce_policies

  parameters = jsonencode({
    listOfAllowedLocations = {
      value = var.allowed_locations
    }
  })
}
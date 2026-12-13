resource "azurerm_management_group" "retail" {
  name         = var.prefix
  display_name = "Retail Platform"
}

resource "azurerm_management_group" "level_two" {
  for_each = {
    platform       = "Platform"
    landingzones   = "Landing Zones"
    sandboxes      = "Sandboxes"
    decommissioned = "Decommissioned"
  }
  name                       = "${var.prefix}-${each.key}"
  display_name               = each.value
  parent_management_group_id = azurerm_management_group.retail.id
}

resource "azurerm_management_group" "platform" {
  for_each = {
    connectivity = "Connectivity"
    management   = "Management"
    security     = "Security"
  }
  name                       = "${var.prefix}-${each.key}"
  display_name               = each.value
  parent_management_group_id = azurerm_management_group.level_two["platform"].id
}

resource "azurerm_management_group" "landingzones" {
  for_each = {
    online = "Online"
    corp   = "Corp"
  }
  name                       = "${var.prefix}-${each.key}"
  display_name               = each.value
  parent_management_group_id = azurerm_management_group.level_two["landingzones"].id
}


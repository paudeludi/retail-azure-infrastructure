#Failure
resource "azurerm_resource_group" "test" {
    provider = azurerm.policy_test
    name = "rg-test-subs"
    location = "uknorth"  
}

resource "azurerm_resource_group" "test-success"{
    provider = azurerm.policy_test
    name = "rg-test-sub-succ"
    location = "ukwest"
}

resource "azurerm_resource_group" "dev-succ"{
    provider = azurerm.policy_test
    name = "rg-dev-sub-succ"
    location = "uksouth"
}
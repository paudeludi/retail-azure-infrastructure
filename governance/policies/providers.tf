provider "azurerm" {
  features {

  }
}

# In your provider file
provider "azurerm" {
  alias           = "policy_test"
  features {}
  subscription_id = var.dev_sub_id
}
resource "azurerm_storage_account" "strg" {
    for_each = "var.stg"
  name                     = "hum"
  resource_group_name      = "each.value.name"
  location                 = "each.value.location"
  account_tier             = "Standard"
  account_replication_type = "GRS"
}
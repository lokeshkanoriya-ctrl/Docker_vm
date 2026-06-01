resource "azurerm_key_vault" "ketvault" {
    for_each = var.keyvaults
  name                        = each.value.name
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  enabled_for_disk_encryption = each.value.enabled_for_disk_encryption
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = each.value.soft_delete_retention_days
  purge_protection_enabled    = each.value.purge_protection_enabled

  sku_name = each.value.sku_name
  
  rbac_authorization_enabled = false
  
  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get",
    ]

    secret_permissions = [
      "Get",
      "Set",
      "Delete",
      "Purge"
    ]

    storage_permissions = [
      "Get",
      "Set",
      "List",
      "Delete",
      "Recover",
      "Purge"
    ]
  }
}

resource "time_sleep" "wait_60_seconds" {
  depends_on = [azurerm_key_vault.ketvault]

  create_duration = "60s"
}

resource "azurerm_key_vault_secret" "vm_pw"{
  depends_on = [ time_sleep.wait_60_seconds] 
  name         = "vm-password"
  value        = "ravi@1234"
  key_vault_id = azurerm_key_vault.ketvault["keyvault1"].id
}
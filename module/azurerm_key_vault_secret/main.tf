resource "azurerm_key_vault_secret" "secret" {

  for_each = var.key_vault_secrets

  name         = each.value.secret_name
  value        = each.value.secret_value
  key_vault_id = data.azurerm_key_vault.key_vault[each.key].id

}
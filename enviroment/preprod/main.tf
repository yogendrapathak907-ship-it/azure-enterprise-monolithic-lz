module "resource_group" {
  source = "../../module/azurerm_resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  depends_on = [module.resource_group]

  source = "../../module/azurerm_virtual_network"
  vnets  = var.vnets
}

module "subnet" {
  depends_on = [
    module.resource_group,
    module.virtual_network
  ]

  source  = "../../module/azurerm_subnet"
  subnets = var.subnets
}

module "public_ip" {
  depends_on = [
    module.resource_group,
    module.virtual_network,
    module.subnet
  ]

  source     = "../../module/azurerm_public_ip"
  public_ips = var.public_ips
}

module "bastion_host" {
  depends_on = [
    module.resource_group,
    module.virtual_network,
    module.subnet,
    module.public_ip
  ]

  source   = "../../module/azurerm_bastion_host"
  bastions = var.bastions
}

module "application_gateway" {
  depends_on = [
    module.resource_group,
    module.virtual_network,
    module.subnet,
    module.public_ip
  ]

  source               = "../../module/azurerm_application_gateway"
  application_gateways = var.application_gateways
}

module "key_vault" {
  depends_on = [
    module.resource_group
  ]

  source     = "../../module/azurerm_key_vault"
  key_vaults = var.key_vaults
}

module "key_vault_secret" {
  depends_on = [
    module.key_vault
  ]

  source            = "../../module/azurerm_key_vault_secret"
  key_vault_secrets = var.key_vault_secrets
}

module "virtual_machine" {
  depends_on = [
    module.resource_group,
    module.virtual_network,
    module.subnet,
    module.bastion_host,
    module.application_gateway,
    module.key_vault,
    module.key_vault_secret
  ]

  source = "../../module/azurerm_virtual_machine"
  vms    = var.vms
}
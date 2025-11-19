provider "azurerm" {
  features {}
  subscription_id = var.subscription_id
  client_id       = var.client_id
  client_secret   = var.client_secret
  tenant_id       = var.tenant_id
}

# Random suffix for global uniqueness
resource "random_id" "suffix" {
  byte_length = 4
}

# Resource Group
resource "azurerm_resource_group" "main" {
  name     = "${var.name_prefix}-rg-${random_id.suffix.hex}"
  location = var.location
  tags     = var.tags
}

# Network Module
module "network" {
  source = "./modules/network"

  resource_group_name = azurerm_resource_group.main.name
  location            = var.location
  vnet_name           = "${var.name_prefix}-vnet"
  public_subnet_name  = "${var.name_prefix}-public-subnet"
  mysql_subnet_name   = "${var.name_prefix}-mysql-subnet"
  public_nsg_name     = "${var.name_prefix}-public-nsg"
  private_nsg_name    = "${var.name_prefix}-private-nsg"
  allowed_ip          = var.allowed_ip
  tags                = var.tags
}

# Database Module
module "database" {
  source = "./modules/database"

  resource_group_name  = azurerm_resource_group.main.name
  location             = var.location
  mysql_server_name    = "${var.name_prefix}-mysql-${random_id.suffix.hex}"
  mysql_subnet_id      = module.network.mysql_subnet_id
  private_dns_zone_id  = module.network.private_dns_zone_id
  db_admin_username    = var.db_admin_username
  db_admin_password    = var.db_admin_password
  db_sku_name          = var.db_sku_name
  tags                 = var.tags

  depends_on = [module.network]
}

# Compute Module (VM only - no application setup)
module "compute" {
  source = "./modules/compute"

  resource_group_name  = azurerm_resource_group.main.name
  location             = var.location
  vm_name              = "${var.name_prefix}-vm"
  vm_size              = var.vm_size
  public_subnet_id     = module.network.public_subnet_id
  public_nsg_id        = module.network.public_nsg_id
  ssh_public_key_path  = var.ssh_public_key_path
  tags                 = var.tags
}

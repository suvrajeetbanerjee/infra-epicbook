resource "azurerm_mysql_flexible_server" "main" {
  name                   = var.mysql_server_name
  resource_group_name    = var.resource_group_name
  location               = var.location
  administrator_login    = var.db_admin_username
  administrator_password = var.db_admin_password
  sku_name               = var.db_sku_name
  version                = "8.0.21"

  storage {
    size_gb = 20
    iops    = 360
  }

  backup_retention_days        = 7
  geo_redundant_backup_enabled = false
  
  delegated_subnet_id = var.mysql_subnet_id
  private_dns_zone_id = var.private_dns_zone_id

  tags = var.tags
}

resource "azurerm_mysql_flexible_database" "epicbook" {
  name                = "bookstore"
  resource_group_name = var.resource_group_name
  server_name         = azurerm_mysql_flexible_server.main.name
  charset             = "utf8"
  collation           = "utf8_unicode_ci"
  
  #Added 
  depends_on          = [azurerm_mysql_flexible_server.main]
}
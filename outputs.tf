output "vm_public_ip" {
  description = "Public IP address of the EpicBook VM"
  value       = module.compute.vm_public_ip
}

output "mysql_fqdn" {
  description = "MySQL Fully Qualified Domain Name"
  value       = module.database.mysql_fqdn
  sensitive   = true
}

output "mysql_username" {
  description = "MySQL administrator username"
  value       = var.db_admin_username
  sensitive   = true
}

output "mysql_password" {
  description = "MySQL administrator password"
  value       = var.db_admin_password
  sensitive   = true
}

output "resource_group_name" {
  description = "Resource group name"
  value       = azurerm_resource_group.main.name
}

output "epicbook_url" {
  description = "URL to access EpicBook website"
  value       = "http://${module.compute.vm_public_ip}"
}

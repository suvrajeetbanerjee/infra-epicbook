#==============================
# Azure Authentication
#==============================
variable "subscription_id" {}
variable "client_id" {}
variable "client_secret" {}
variable "tenant_id" {}

#==============================
# Resource Naming and Location
#==============================
variable "name_prefix" {
  description = "Prefix for naming Azure resources"
  type        = string
  default     = "dev-epicbook"
}

variable "location" {
  description = "Azure region for resource deployment"
  type        = string
  default     = "centralindia"
}

variable "tags" {
  description = "Tags to assign to resources"
  type        = map(string)
  default = {
    Environment = "Production"
    Project     = "EpicBook"
  }
}

#==============================
# Network Configuration
#==============================
variable "allowed_ip" {
  description = "Allowed IP address for SSH access to VM"
  type        = string
  default     = "*"
}

#==============================
# Database Configuration
#==============================
variable "db_admin_username" {
  description = "MySQL administrator username"
  type        = string
  sensitive   = true
}

variable "db_admin_password" {
  description = "MySQL administrator password"
  type        = string
  sensitive   = true
}

variable "db_sku_name" {
  description = "MySQL SKU Name"
  type        = string
  default     = "B_Standard_B2ms"
}

#==============================
# VM Configuration
#==============================
variable "vm_size" {
  description = "Size of the Virtual Machine"
  type        = string
  default     = "Standard_D2ads_v6"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key for VM access"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

#==============================
# Application Repository
#==============================
variable "epicbook_repo_url" {
  description = "GitHub repository URL for EpicBook application"
  type        = string
  default     = "https://github.com/pravinmishraaws/theepicbook.git"
}

variable "epicbook_branch" {
  description = "Git branch to deploy"
  type        = string
  default     = "main"
}

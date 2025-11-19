variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vm_name" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "public_nsg_id" {
  type = string
}

variable "ssh_public_key_path" {
  type = string
}

variable "tags" {
  type = map(string)
}
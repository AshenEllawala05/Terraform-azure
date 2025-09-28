variable "rg_name" {
  description = "Resource group name"
  type        = string
  
}

variable "location" {
  description = "Azure region"
  type        = string
  
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
  
}

variable "vm_name" {
  description = "Size of the virtual machine"
  type        = string

}

variable "admin_username" {
  description = "Admin username for the VM"
  type        = string
  
}

variable "ssh_public_key" {
  description = "SSH public key for VM access"
  type        = string
  
}


output "vm_public_ip" {
  value       = azurerm_public_ip.vm_public_ip.ip_address
  description = "Public IP of the Linux VM"
}

output "vm_name" {
  value = azurerm_linux_virtual_machine.vm.name
}

output "nic_id" {
  value = azurerm_network_interface.vm_nic.id
}

output "nsg_id" {
  value = azurerm_network_security_group.vm_nsg.id
}

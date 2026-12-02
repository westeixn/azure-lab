variable "location" {
  description = "Region of Azure"
  type        = string
  default     = "East US"
}
variable "vnet_cidr" {
  description = "Block of IP addresses for the VNet"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}
variable "subnet_cidr" {
  description = "Block of IP addresses for the subnet"
  type        = list(string)
  default     = ["10.0.1.0/24"]
}
variable "username_vm" {
  description = "Username to access the VM"
  type        = string
  default     = "adminuser"
}
variable "vm_size" {
  description = "Size of the VM"
  type        = string
  default     = "Standard_D2als_v7"
}
variable "allowed_ssh_ip" {
  description = "My public IP address (ex: 200.x.x.x/32)"
  sensitive   = true
  type        = string
  validation {
    condition     = can(cidrhost(var.allowed_ssh_ip, 0)) && endswith(var.allowed_ssh_ip, "/32") && strcontains(var.allowed_ssh_ip, ".") && var.allowed_ssh_ip != "0.0.0.0/32"
    error_message = "Invalid IP address format. Please provide a valid public IP address in the specific CIDR notation: x.x.x.x/32. 0.0.0.0/32 is not allowed."
  }
}
variable "ssh_public_key" {
  description = "Public SSH key for VM access"
  sensitive   = true
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
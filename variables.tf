variable "env" {
  type        = string
  description = "Environment name"

  validation {
    condition     = contains(["dev", "test", "prod"], var.env)
    error_message = "env must be dev, test or prod."
  }
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "vnet_address_space" {
  type        = string
  description = "Address space for the VNet of this environment"
}
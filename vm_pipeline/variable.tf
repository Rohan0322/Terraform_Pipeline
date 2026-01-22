variable "rg_name" {
  default = "Testrg"
  type    = string
}

variable "location" {
  default = "eastus2"
  type    = string
}

variable "vnet_name" {
  default = "terraform_Vnet"
  type    = string
}

variable "address_space" {
  default = ["10.0.0.0/16"]
  type    = list(string)
}

variable "address_prefix" {

  type = list(object({
    name             = string
    address_prefixes = list(string)
  }))
  default = [
    {
      name             = "subnet1"
      address_prefixes = ["10.0.1.0/24"]
    },
    {
      name             = "subnet2"
      address_prefixes = ["10.0.2.0/24"]
    }
  ]
}

variable "nsg_name" {
  default = "tf_nsg"
  type    = string
}

variable "pip_name" {
  default = "tf_pip"
  type    = string
}

variable "nic_name" {
  default = "tf_nic"
  type    = string
}

variable "vm_name" {
  default = "LinuxVMTF"
  type    = string
}
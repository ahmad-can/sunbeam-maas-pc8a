variable "hostname" {
  description = "Name of the machine"
  type        = string
}

variable "physical_interfaces" {
  description = "Network physical interfaces of the machine"
  type = list(object({
    mac_address = string
    name        = string
  }))
}

variable "bond_interfaces" {
  description = "Network bond interfaces of the machine"
  type = list(object({
    name                  = string
    parents               = list(string)
    tags                  = optional(list(string))
    mtu                   = optional(number)
    bond_mode             = optional(string)
    bond_miimon           = optional(number)
    bond_lacp_rate        = optional(string)
    bond_xmit_hash_policy = optional(string)
  }))
}

variable "bridge_interfaces" {
  description = "Manage network bridges of the machine"
  type = list(object({
    name        = string
    parent      = string
    bridge_type = string
    vlan        = optional(string)
    tags        = optional(list(string))
    mtu         = optional(number)
  }))
}

variable "vlan_interfaces" {
  description = "Network VLAN interfaces of the machine"
  type = list(object({
    parent    = string
    vlan      = string
    fabric    = string
    name      = string
    tags      = optional(list(string))
    accept_ra = optional(bool)
    mtu       = optional(number)
  }))
}

variable "network_links" {
  description = "Network link interfaces of the machine"
  type = list(object({
    network_interface = string
    subnet            = string
    mode              = string
  }))
}

variable "storage" {
  description = "Storage configuration"
  type = list(object({
    name           = string
    size_gigabytes = number
    block_size     = number
    model          = optional(string)
    serial         = optional(string)
    is_boot_device = optional(bool)
    tags           = optional(list(string))
    partitions = optional(list(object({
      size_gigabytes = number
      label          = optional(string)
      fs_type        = optional(string)
      mount_point    = optional(string)
    })))
    }
  ))
}

data "maas_machine" "machine" {
  hostname = var.hostname
}

data "maas_network_interface_physical" "interface" {
  for_each = {
    for interface in var.physical_interfaces : interface.name => interface
  }
  machine = data.maas_machine.machine.id
  name    = each.value.name
}

resource "maas_network_interface_bond" "interface" {
  for_each = {
    for interface in var.bond_interfaces : interface.name => interface
  }
  machine               = data.maas_machine.machine.id
  name                  = each.value.name
  parents               = each.value.parents
  tags                  = each.value.tags
  bond_mode             = each.value.bond_mode
  bond_miimon           = each.value.bond_miimon
  bond_lacp_rate        = each.value.bond_lacp_rate
  bond_xmit_hash_policy = each.value.bond_xmit_hash_policy
  mtu                   = each.value.mtu
}

resource "maas_network_interface_bridge" "interface" {
  for_each = {
    for interface in var.bridge_interfaces : interface.name => interface
  }
  machine     = data.maas_machine.machine.id
  name        = each.value.name
  parent      = each.value.parent
  tags        = each.value.tags
  bridge_type = each.value.bridge_type
  vlan        = each.value.vlan
  mtu         = each.value.mtu
}

resource "maas_network_interface_vlan" "interface" {
  depends_on = [maas_network_interface_bond.interface, ]
  for_each = {
    for interface in var.vlan_interfaces : interface.name => interface
  }
  machine   = data.maas_machine.machine.id
  parent    = each.value.parent
  vlan      = each.value.vlan
  fabric    = each.value.fabric
  tags      = each.value.tags
  accept_ra = each.value.accept_ra
  mtu       = each.value.mtu
}

resource "maas_network_interface_link" "link" {
  depends_on = [maas_network_interface_bond.interface, maas_network_interface_bridge.interface, maas_network_interface_vlan.interface]
  for_each = {
    for link in var.network_links : link.network_interface => link
  }
  machine           = data.maas_machine.machine.id
  network_interface = each.value.network_interface
  subnet            = each.value.subnet
  mode              = each.value.mode
}

resource "maas_block_device" "storage" {
  for_each = {
    for storage in var.storage : "${storage.model}-${storage.serial}" => storage
  }

  machine        = data.maas_machine.machine.id
  name           = each.value.name
  size_gigabytes = each.value.size_gigabytes
  block_size     = each.value.block_size
  model          = each.value.model
  serial         = each.value.serial
  is_boot_device = each.value.is_boot_device
  tags           = each.value.tags

  dynamic "partitions" {
    for_each = each.value.partitions != null ? each.value.partitions : []
    content {
      size_gigabytes = partitions.value.size_gigabytes
      fs_type        = partitions.value.fs_type
      mount_point    = partitions.value.mount_point
      label          = partitions.value.label
    }
  }
}

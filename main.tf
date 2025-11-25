

data "maas_fabric" "management" {
name = "management-fabric"
}

data "maas_fabric" "data" {
name = "data-fabric"
}

data "maas_vlan" "vlan_3400" {
fabric = data.maas_fabric.management.id
vlan = 3400
}

data "maas_vlan" "vlan_3402" {
fabric = data.maas_fabric.management.id
vlan = 3402
}

data "maas_vlan" "vlan_3403" {
fabric = data.maas_fabric.data.id
vlan = 3403
}

data "maas_vlan" "vlan_3404" {
fabric = data.maas_fabric.data.id
vlan = 3404
}

data "maas_vlan" "vlan_3405" {
fabric = data.maas_fabric.data.id
vlan = 3405
}

data "maas_vlan" "vlan_3406" {
fabric = data.maas_fabric.data.id
vlan = 3406
}

data "maas_vlan" "vlan_3407" {
fabric = data.maas_fabric.data.id
vlan = 3407
}

data "maas_vlan" "vlan_3408" {
fabric = data.maas_fabric.data.id
vlan = 3408
}

data "maas_vlan" "vlan_3409" {
fabric = data.maas_fabric.data.id
vlan = 3409
}

data "maas_subnet" "internal-space" {
cidr = "10.21.7.0/24"
}

data "maas_subnet" "public-space" {
cidr = "10.21.8.0/24"
}

data "maas_subnet" "ceph-access-space" {
cidr = "10.21.4.0/24"
}

data "maas_subnet" "ceph-replica-space" {
cidr = "10.21.5.0/24"
}

data "maas_subnet" "overlay-space" {
cidr = "10.21.6.0/24"
}

data "maas_subnet" "tenant-storage-space" {
cidr = "10.21.9.0/24"
}

data "maas_subnet" "provider-space" {
cidr = "91.189.88.0/28"
}

data "maas_subnet" "oam" {
cidr = "10.21.2.0/24"
}

data "maas_subnet" "admin" {
cidr = "10.21.3.0/24"
}
/*
resource "maas_subnet_ip_range" "public-api" {
subnet = data.maas_subnet.public-space.id
type = "reserved"
start_ip = "10.11.8.16"
end_ip = "10.11.9.40"
comment = "pc8a-public-api"
}

resource "maas_subnet_ip_range" "internal-api" {
subnet = data.maas_subnet.internal-space.id
type = "reserved"
start_ip = "10.21.7.41"
end_ip = "10.21.7.50"
comment = "pc8a-internal-api"
}
*/
resource "maas_vm_host_machine" "ahmad-sunbeam-juju-controller" {
for_each = {
"1" = "pc8a-az-1"
}

vm_host = each.key
hostname = "ahmad-sunbeam-juju-${each.key}"
cores = 2
memory = 4096
zone=each.value
storage_disks {
size_gigabytes = 30
}

network_interfaces{
name = "eno1"
subnet_cidr = data.maas_subnet.oam.cidr
fabric = data.maas_subnet.oam.fabric
}

}

resource "maas_vm_host_machine" "ahmad-sunbeam-controller" {
for_each = {
"1" = "pc8a-az-1"
}

vm_host = each.key
hostname = "ahmad-sunbeam-${each.key}"
cores = 2
memory = 4096
zone = each.value
storage_disks {
size_gigabytes = 30
}

network_interfaces{
name = "eno1"
subnet_cidr = data.maas_subnet.oam.cidr
fabric = data.maas_subnet.oam.fabric
}

}

locals {
 juju_machines = [for _,juju in maas_vm_host_machine.ahmad-sunbeam-juju-controller: juju.id]
 sunbeam_machines = [for _,juju in maas_vm_host_machine.ahmad-sunbeam-controller: juju.id]
}

resource "maas_tag" "ahmad-pc8a" {
name = "ahmad-pc8a"
machines = concat(
[],
local.juju_machines,
local.sunbeam_machines
)
}


resource "maas_tag" "ahmad-sunbeam" {
name = "ahmad-sunbeam"
machines = concat(
local.sunbeam_machines
)
}

resource "maas_tag" "ahmad-juju-controller" {
name = "ahmad-juju-controller"
machines = concat(
local.juju_machines,
)
}


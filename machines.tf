

module pc8a-rb3-n1 {
source = "./modules/machine"
hostname = "pc8a-rb3-n1"
physical_interfaces = [
{
mac_address = "8c:84:74:0d:09:88"
name = "ens20f0"
},
{
mac_address = "8c:84:74:0d:09:89"
name = "ens20f1"
},
{
mac_address = "8c:84:74:0d:09:8a"
name = "ens20f2"
},
{
mac_address = "8c:84:74:0d:09:8b"
name = "ens20f3"
},
{
mac_address = "b8:e9:24:37:36:da"
name = "ens1f0np0"
},
{
mac_address = "b8:e9:24:37:36:db"
name = "ens1f1np1"
},
{
mac_address = "b8:e9:24:37:38:0b"
name = "ens2f1np1"
},
{
mac_address = "b8:e9:24:37:38:0a"
name = "ens2f0np0"
},
]


bond_interfaces = {
name = "bondm"
parents = ["ens20f0", "ens20f1", "ens20f2", "ens20f3"]
tags = ""
bond_mode = "802.3ad"
bond_miimon = 100
bond_lacp_rate = "fast"
bond_xmit_hash_policy = "layer2+3"
mtu = 1500
}

bridge_interfaces = {
  name        = "br-bond2"
parents = [
            "ens2f0np0"
        ]
  bridge_type = "ovs"

}

vlan_interfaces = {
  parent    = each.value.parent
  vlan      = each.value.vlan
  fabric    = each.value.fabric
  tags      = each.value.tags
  accept_ra = each.value.accept_ra
  mtu       = each.value.mtu

 
}

network_links = [
{
  network_interface = "bondm"
  subnet            =  data.maas_subnet.oam.cidr
  mode              = "AUTO"
},
{
  network_interface = "bondm.3402"
  subnet            =  data.maas_subnet.admin-space.cidr
  mode              = "AUTO"
},
{
  network_interface = "br-bond2.3403"
  subnet            =  data.maas_subnet.internal-space.cidr
  mode              = "AUTO"
},{
  network_interface = "br-bond2.3406"
  subnet            =  data.maas_subnet.ceph-replica-space.cidr
  mode              = "AUTO"
},{
  network_interface = "ens1f0np0.3404"
  subnet            =  data.maas_subnet.public-space.cidr
  mode              = "AUTO"
},{
  network_interface = "ens1f0np0.3405"
  subnet            =  data.maas_subnet.ceph-access-space.cidr
  mode              = "AUTO"
},{
  network_interface = "ens1f0np0.3407"
  subnet            =  data.maas_subnet.overlay-space.cidr
  mode              = "AUTO"
}
]


}

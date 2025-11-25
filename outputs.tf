

output "debug_me" {

value = {
id = data.maas_vlan.vlan_3403.id
name = data.maas_vlan.vlan_3403.name
fabric = data.maas_vlan.vlan_3403.fabric
vid = data.maas_vlan.vlan_3403.vlan
}
}

output "debug_subnet_oam" {
value = data.maas_subnet.oam
}

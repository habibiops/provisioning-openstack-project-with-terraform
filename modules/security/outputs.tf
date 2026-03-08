output "tf_external_access" {
  value = {
    id   = openstack_networking_secgroup_v2.tf_external_access.id,
    name = openstack_networking_secgroup_v2.tf_external_access.name
  }
}

output "keypair" {
  value = openstack_compute_keypair_v2.tf_demo_keypair.name
}

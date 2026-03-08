resource "openstack_compute_instance_v2" "tf-hello-compute" {
  name = var.compute_instance_name
  image_name  = var.compute_image_name
  flavor_name = var.compute_flavor_name
  key_pair    = var.keypair

  security_groups = var.security_groups

  network {
    name = var.network_name
  }
}


output "compute_instance" {
  value = {
    id          = openstack_compute_instance_v2.tf-hello-compute.id
    name        = openstack_compute_instance_v2.tf-hello-compute.name
    image_name  = openstack_compute_instance_v2.tf-hello-compute.image_name
    flavor_name = openstack_compute_instance_v2.tf-hello-compute.flavor_name
  }
}


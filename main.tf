module "security" {
  source = "modules/security"

  ssh_keypair_name    = "tf-demo-keypair"
  ssh_pubkey_filename = "ssh_key.pub"
}

module "storage" {
  source = "modules/storage"

  instance_id = module.compute.compute_instance.id
  volume_name = "tf-volume"
  volume_type = "ceph"
}

module "compute" {
  source = "modules/compute"

  keypair             = module.security.keypair
  security_groups     = [module.security.tf_external_access.name]
  compute_flavor_name = "small"
  compute_image_name  = "Ubuntu 22.04 LTS"
  network_name        = "external_network"
}

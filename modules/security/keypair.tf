resource "openstack_compute_keypair_v2" "tf_demo_keypair" {
  name       = var.ssh_keypair_name
  public_key = file(var.ssh_pubkey_filename)
}
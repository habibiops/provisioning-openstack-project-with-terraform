resource "openstack_blockstorage_volume_v3" "volume-1" {
  size = var.volume_size
  volume_type = var.volume_type
  name = var.volume_name
}

resource "openstack_compute_volume_attach_v2" "va_1" {
  instance_id = var.instance_id
  volume_id   = openstack_blockstorage_volume_v3.volume-1.id
}
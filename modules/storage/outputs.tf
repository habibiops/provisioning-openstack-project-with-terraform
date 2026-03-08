output "blockstorage" {
  value = {
    id = openstack_blockstorage_volume_v3.volume-1.id,
    name = openstack_blockstorage_volume_v3.volume-1.name,
    device = openstack_compute_volume_attach_v2.va_1.device,
    instance_id = openstack_compute_volume_attach_v2.va_1.instance_id
  }
}

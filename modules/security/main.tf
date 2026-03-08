resource "openstack_networking_secgroup_v2" "tf_external_access" {
  name        = var.secgroup_tf_external_access_name
  description = var.secgroup_tf_external_access_description
}

resource "openstack_networking_secgroup_rule_v2" "ipv4_egress_rule" {
  direction         = "egress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 1
  port_range_max    = 65535
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.tf_external_access.id
}

resource "openstack_networking_secgroup_rule_v2" "ipv6_egress_rule" {
  direction         = "egress"
  ethertype         = "IPv6"
  protocol          = "tcp"
  port_range_min    = 1
  port_range_max    = 65535
  remote_ip_prefix  = "::/0"
  security_group_id = openstack_networking_secgroup_v2.tf_external_access.id
}

resource "openstack_networking_secgroup_rule_v2" "ipv4_ingress_rule" {
  direction         = "ingress"
  ethertype         = "IPv4"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = "0.0.0.0/0"
  security_group_id = openstack_networking_secgroup_v2.tf_external_access.id
}

resource "openstack_networking_secgroup_rule_v2" "ipv6_ingress_rule" {
  direction         = "ingress"
  ethertype         = "IPv6"
  protocol          = "tcp"
  port_range_min    = 22
  port_range_max    = 22
  remote_ip_prefix  = "::/0"
  security_group_id = openstack_networking_secgroup_v2.tf_external_access.id
}

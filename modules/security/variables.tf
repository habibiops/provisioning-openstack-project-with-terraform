variable "ssh_keypair_name" {
  type = string
}

variable "ssh_pubkey_filename" {
  type = string
}

variable "secgroup_tf_external_access_name" {
  type    = string
  default = "tf_external_access"
}

variable "secgroup_tf_external_access_description" {
  type    = string
  default = "Allow external SSH connection"
}

variable "keypair" {
  type = string
}

variable "security_groups" {
  type = list(string)
}

variable "compute_instance_name" {
  type = string
  default = "tf-hello-compute"
}

variable "compute_image_name" {
  type = string
}

variable "compute_flavor_name" {
  type = string
}

variable "network_name" {
  type = string
}

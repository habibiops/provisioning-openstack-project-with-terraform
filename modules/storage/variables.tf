variable "volume_name" {
  type = string
}

variable "volume_type" {
  type = string
}

variable "volume_size" {
  type = number
  default = 10
}

variable "instance_id" {
  type = string
}

variable "subnet_id" {}

variable "security_group_id" {}

variable "key_name" {
  description = "SSH key pair name"
}

variable "instance_type" {
  default = "t3.micro"
}

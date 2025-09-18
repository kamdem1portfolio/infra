variable "aws_region" {
  default = "us-east-1"
}

variable "instance_type" {
  default = "t3.medium"
}

variable "nodes_count" {
  default = 3
}

variable "key_name" {
  description = "Clé SSH déjà créée sur AWS"
}

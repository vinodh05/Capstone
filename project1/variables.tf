variable "aws_region" {
  type = string
  default = "ap-south-2"
}

variable "project_name" {
  type = string
  default = "vin-project1"
}

variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "public_subnet" {
  type = string
  default = "10.0.1.0/24"
}

variable "allowed_ssh_cidr" {
  type = string
  default = "0.0.0.0/0"
}

variable "key_name" {
  type = string
  default = "Vinodh_Terraform"
}

variable "private_key_path" {
  type = string
  default = "./Vinodh_Terraform.pem"
}

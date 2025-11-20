variable "region" {
  description = "AWS region"
}

variable "name" {
  description = "Name of my VPC/EKS cluster"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
}

variable "az_count" {
  description = "Avaliability zones"
}

variable "public_subnets" {
  description = "public subnet ip"
}

variable "private_subnets" {
  description = "private subnet id"
}

variable "intra_subnets" {
  description = "intra subnet id"
}


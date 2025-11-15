variable "region" {
  # description = "The AWS region to deploy resources in."
  type        = string
  default     = "eu-north-1"
}

variable "cluster_name" {
  # description = "Name of the EKS cluster."
  type        = string
  default     = "EKS-cluster"
}

variable "vpc_cidr" {
  # description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "private_subnets" {
  # description = "List of private subnet CIDR blocks."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "public_subnets" {
  # description = "List of public subnet CIDR blocks."
  type        = list(string)
  default     = ["10.0.101.0/24", "10.0.102.0/24"]
}

variable "node_group_instance_type" {
  # description = "EC2 instance type for the worker nodes."
  type        = string
  default     = "c7i-flex.large"
}

variable "eks_version" {
  type        = string
   default    = "1.34"
}
variable "users_domain" {
  default = "shebl22.me"
}
variable "panel_domain" {
  default = "shebl22vip.tech"
}

locals {
  secrets = yamldecode(file("${path.module}/variables.yaml"))
}
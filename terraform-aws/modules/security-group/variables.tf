variable "vpc_id" {
  description = "VPC ID where the security group will be created"
  type        = string
}

variable "name" {
  description = "Name prefix for the security group"
  type        = string
}

variable "owner" {
  description = "Owner tag for the security group"
  type        = string
}

variable "environment" {
  description = "Environment tag for the security group"
  type        = string
}

variable "cost_center" {
  description = "Cost center tag for the security group"
  type        = string
}

variable "application" {
  description = "Application tag for the security group"
  type        = string
}

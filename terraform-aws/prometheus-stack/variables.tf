# AWS Region
variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
}

# EC2 Instance Variables
variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "Instance type for the EC2 instance"
  type        = string
  default     = "t4g.micro"
}

variable "key_name" {
  description = "Key pair name for the EC2 instance"
  type        = string
}

variable "instance_count" {
  description = "Number of instances to launch"
  type        = number
  default     = 1
}

variable "volume_size" {
  description = "Size of the root volume in GB"
  type        = number
  default     = 20
}

# VPC Variables
variable "vpc_id" {
  description = "VPC ID where resources will be created"
  type        = string
}

variable "subnet_ids" {
  description = "List of subnet IDs"
  type        = list(string)
}

# Tags
variable "name" {
  description = "Name tag for resources"
  type        = string
}

variable "owner" {
  description = "Owner tag for resources"
  type        = string
}

variable "environment" {
  description = "Environment tag for resources"
  type        = string
}

variable "cost_center" {
  description = "Cost center tag for resources"
  type        = string
}

variable "application" {
  description = "Application tag for resources"
  type        = string
}

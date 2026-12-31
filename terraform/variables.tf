variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "eu-central-1"
}

variable "environment" {
  description = "Environment name used for tagging"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Name prefix for resources"
  type        = string
  default     = "devops-week01"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type for the web server"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH to the instance. Use your public IP with /32. Empty disables SSH ingress."
  type        = string
  default     = ""
}

variable "bucket_name" {
  description = "Globally unique S3 bucket name for application assets"
  type        = string
}

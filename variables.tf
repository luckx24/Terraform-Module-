variable "region" {
  description = "AWS region to create resources in"
  type        = string
  default     = "ap-south-1"
}

variable "name" {
  description = "Name tag for the instance"
  type        = string
  default     = "example-ec2"
}

variable "ami" {
  description = "AMI id to use (optional)"
  type        = string
  default     = ""
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "EC2 key pair name (optional)"
  type        = string
  default     = ""
}

variable "vpc_security_group_ids" {
  description = "List of security group IDs to attach (optional)"
  type        = list(string)
  default     = []
}

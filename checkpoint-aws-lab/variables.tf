variable "region" {
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  default     = "lab"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  type        = string
  default     = "10.0.2.0/24"
}

# Check Point
variable "cp_ami_id" {
  type        = string
  description = "Check Point AMI"
}

variable "cp_instance_type" {
  type        = string
  default     = "c6in.large"
}

variable "key_name" {
  type = string
}

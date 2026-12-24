variable "aws_region" {
  type        = string
  default     = "ap-south-1"
  description = "AWS deployment region"
}

variable "environment" {
  type        = string
  default     = "production"
  description = "Environment identifier"
}

variable "instance_type" {
  type        = string
  default     = "m7i-flex.large"
  description = "EC2 Instance type"
}

variable "key_name" {
  type        = string
  default     = "deployer-key"
  description = "AWS SSH Key pair name"
}

variable "allowed_ssh_cidr" {
  type        = string
  default     = "0.0.0.0/0"
  description = "Allowed CIDR block for SSH access"
}

variable "domain_name" {
  type        = string
  default     = "app.example.com"
  description = "Target domain name"
}
# Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release)

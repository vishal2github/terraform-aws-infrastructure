variable "aws_profile" {
  type        = string
  description = "AWS CLI profile used for authentication"
  default     = "terraform-sso"

  validation {
    condition     = length(trimspace(var.aws_profile)) > 0
    error_message = "The aws_profile must not be empty or contain only whitespace."
  }
}

variable "aws_region" {
  type        = string
  description = "AWS region where infrastructure will be deployed"

  validation {
    condition     = length(trimspace(var.aws_region)) > 0
    error_message = "The aws_region must not be empty or contain only whitespace."
  }
}

variable "project_name" {
  type        = string
  description = "Name of the project"

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "The project_name must not be empty or contain only whitespace."
  }
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for VPC"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "The vpc_cidr must be a valid IPv4 CIDR block."
  }
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "List of public subnet CIDRs"

  validation {
    condition = (
      length(var.public_subnet_cidrs) > 0 &&
      alltrue([
        for cidr in var.public_subnet_cidrs :
        can(cidrnetmask(cidr))
      ])
    )

    error_message = "public_subnet_cidrs must contain at least one valid IPv4 CIDR block."
  }
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"

  validation {
    condition     = length(trimspace(var.instance_type)) > 0
    error_message = "The instance_type must not be empty or contain only whitespace."
  }
}

variable "key_name" {
  type        = string
  description = "Name of the existing AWS EC2 key pair"

  validation {
    condition     = length(trimspace(var.key_name)) > 0
    error_message = "The key_name value must not be empty or contain only whitespace."
  }
}

variable "ssh_allowed_cidr" {
  type        = string
  description = "CIDR block allowed to access EC2 through SSH"

  validation {
    condition     = can(cidrnetmask(var.ssh_allowed_cidr))
    error_message = "The ssh_allowed_cidr must be a valid IPv4 CIDR block."
  }
}

variable "http_allowed_cidr" {
  type        = string
  description = "CIDR block allowed to access EC2 through HTTP"

  validation {
    condition     = can(cidrnetmask(var.http_allowed_cidr))
    error_message = "The http_allowed_cidr must be a valid IPv4 CIDR block."
  }
}

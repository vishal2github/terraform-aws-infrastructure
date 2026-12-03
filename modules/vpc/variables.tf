variable "vpc_cidr" {
  type        = string
  description = "CIDR block for VPC"

  validation {
    condition = (
      can(cidrnetmask(var.vpc_cidr)) &&
      try(
        tonumber(split("/", var.vpc_cidr)[1]) >= 16 &&
        tonumber(split("/", var.vpc_cidr)[1]) <= 28,
        false
      )
    )

    error_message = "The vpc_cidr must be a valid IPv4 CIDR block with a prefix between /16 and /28."
  }
}

variable "project_name" {
  type        = string
  description = "Name used for tagging"

  validation {
    condition     = length(trimspace(var.project_name)) > 0
    error_message = "The project_name value must not be empty or contain only whitespace."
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
        can(cidrnetmask(cidr)) &&
        try(
          tonumber(split("/", cidr)[1]) >= 16 &&
          tonumber(split("/", cidr)[1]) <= 28,
          false
        )
      ])
    )

    error_message = <<EOF
    "public_subnet_cidrs must contain at least one valid IPv4 CIDR block,
    each with a prefix between /16 and /28."
    EOF
  }
}

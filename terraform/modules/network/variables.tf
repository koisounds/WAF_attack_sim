variable "name" {
  description = "Name prefix for resources."
  type        = string
}

variable "cidr" {
  description = "VPC CIDR block, e.g. 10.20.0.0/16"
  type        = string
}

variable "az_count" {
  description = "Number of AZs to use (2 or 3 typical)."
  type        = number
  default     = 2

  validation {
    condition     = var.az_count >= 2 && var.az_count <= 3
    error_message = "az_count must be 2 or 3."
  }
}

variable "public_subnet_newbits" {
  description = "Newbits for public subnet CIDR calculation (cidrsubnet). With /16 VPC and newbits=8 => /24 subnets."
  type        = number
  default     = 8
}

variable "private_subnet_newbits" {
  description = "Newbits for private subnet CIDR calculation (cidrsubnet). With /16 VPC and newbits=8 => /24 subnets."
  type        = number
  default     = 8
}

variable "enable_nat_gateway" {
  description = "Whether to create a NAT gateway for private subnets."
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "If true, creates a single NAT gateway in the first public subnet (cheaper). If false, one NAT per AZ."
  type        = bool
  default     = true
}

variable "enable_flow_logs" {
  description = "Whether to enable VPC Flow Logs to CloudWatch."
  type        = bool
  default     = false
}

variable "flow_logs_retention_days" {
  description = "CloudWatch log group retention for VPC flow logs."
  type        = number
  default     = 14
}

variable "tags" {
  description = "Extra tags to apply to all resources."
  type        = map(string)
  default     = {}
}

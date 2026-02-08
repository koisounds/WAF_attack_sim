variable "name" {
  description = "Name prefix for ALB resources."
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the ALB will be deployed."
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the ALB (2+ recommended)."
  type        = list(string)

  validation {
    condition     = length(var.public_subnet_ids) >= 2
    error_message = "public_subnet_ids must include at least 2 subnets (multi-AZ)."
  }
}

variable "certificate_arn" {
  description = "ACM certificate ARN for the HTTPS listener."
  type        = string
}

variable "target_port" {
  description = "Port the ALB forwards traffic to on the target (ECS task/container)."
  type        = number
  default     = 8080
}

variable "health_check_path" {
  description = "Health check path for the target group."
  type        = string
  default     = "/health"
}

variable "enable_deletion_protection" {
  description = "Enable deletion protection on the ALB (recommended for prod)."
  type        = bool
  default     = false
}

variable "idle_timeout" {
  description = "ALB idle timeout in seconds."
  type        = number
  default     = 60
}

variable "enable_access_logs" {
  description = "Enable ALB access logs to S3."
  type        = bool
  default     = false
}

variable "access_logs_s3_bucket" {
  description = "S3 bucket name for ALB access logs (required if enable_access_logs=true)."
  type        = string
  default     = ""
}

variable "access_logs_prefix" {
  description = "S3 prefix for ALB access logs."
  type        = string
  default     = ""
}

variable "tags" {
  description = "Extra tags to apply to ALB resources."
  type        = map(string)
  default     = {}
}

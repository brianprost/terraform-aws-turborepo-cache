variable "project_name" {
  description = "Name prefix for all resources"
  type        = string
  default     = "turborepo-cache"
}

variable "aws_region" {
  description = "AWS region to deploy to"
  type        = string
  default     = "us-east-1"
}

variable "turbo_token" {
  description = "Secret token for Turborepo authentication (generate with: openssl rand -hex 32)"
  type        = string
  sensitive   = true
}

variable "package_manager" {
  description = "Package manager used in the Turborepo (e.g., npm, bun, pnpm)"
  type        = string
  default     = "npm"
}

variable "cache_expiration_days" {
  description = "Number of days before cached artifacts expire"
  type        = number
  default     = 30
}

variable "lambda_timeout" {
  description = "Lambda function timeout in seconds"
  type        = number
  default     = 30
}

variable "lambda_memory_size" {
  description = "Lambda function memory in MB"
  type        = number
  default     = 512
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default = {
    Project   = "turborepo-cache"
    ManagedBy = "terraform"
  }
}

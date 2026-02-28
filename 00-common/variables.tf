variable "bucket_name" {
  description = "Base name for the S3 bucket to store provider lock files (no suffix). Must be globally unique."
  type        = string

  default = "tesis-tf-prov-lock"

  validation {
    condition     = length(var.bucket_name) > 3
    error_message = "bucket_name must be longer than 3 characters"
  }
}

variable "bucket_suffix" {
  description = "Optional suffix appended to `bucket_name` to make it unique (no leading hyphen)."
  type        = string
  default     = "1681ecf"
}

variable "aws_profile" {
  description = "AWS CLI profile name to use (optional). If empty, default credential chain is used."
  type        = string
  default     = "tesis"
}

variable "aws_region" {
  description = "AWS region to create the S3 bucket in."
  type        = string
  default     = "us-east-2"
}

variable "environment" {
  description = "Environment tag for the bucket."
  type        = string
  default     = "prod"
}

locals {
  bucket_full_name = var.bucket_suffix != "" ? "${var.bucket_name}-${var.bucket_suffix}" : var.bucket_name
}

output "bucket_full_name" {
  description = "Computed S3 bucket name (base + optional suffix)"
  value       = local.bucket_full_name
}

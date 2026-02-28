terraform {
	required_version = ">= 1.0.0"

	required_providers {
		aws = {
			source  = "hashicorp/aws"
			version = ">= 4.0"
		}
	}
}

provider "aws" {
	region = var.aws_region
	profile = var.aws_profile
}

resource "aws_s3_bucket" "provider_lock_bucket" {
	bucket = local.bucket_full_name
	acl    = "private"

	versioning {
		enabled = true
	}

	server_side_encryption_configuration {
		rule {
			apply_server_side_encryption_by_default {
				sse_algorithm = "AES256"
			}
		}
	}

	tags = {
		Name        = local.bucket_full_name
		Environment = var.environment
		ManagedBy   = "terraform"
	}
}

resource "aws_s3_bucket_public_access_block" "block" {
	bucket = aws_s3_bucket.provider_lock_bucket.id

	block_public_acls       = true
	block_public_policy     = true
	ignore_public_acls      = true
	restrict_public_buckets = true
}

output "bucket_name" {
	description = "S3 bucket name to use for provider lock files"
	value       = aws_s3_bucket.provider_lock_bucket.bucket
}


output "s3_bucket_name" {
  description = "Name of the S3 bucket for Terraform state"
  value       = aws_s3_bucket.tf_backend.bucket
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket for Terraform state"
  value       = aws_s3_bucket.tf_backend.arn
}

output "backend_configuration" {
  description = "Backend configuration for your main Terraform code"
  value = {
    bucket         = aws_s3_bucket.tf_backend.bucket
    key            = "eks/terraform.tfstate"
    region         = var.aws_region
    use_lockfile   = true
  }
}

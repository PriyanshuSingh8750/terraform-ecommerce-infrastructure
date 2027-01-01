output "bucket_name" {
  description = "Name of the E-Commerce product assets bucket"
  value       = aws_s3_bucket.product_assets.bucket
}

output "bucket_arn" {
  description = "ARN of the E-Commerce product assets bucket"
  value       = aws_s3_bucket.product_assets.arn
}

output "storage_bucket_names" {
  description = "Map of logical storage keys to S3 bucket names."
  value = {
    for k, b in aws_s3_bucket.storage : k => b.bucket
  }
}

output "storage_bucket_keys" {
  description = "Logical keys created by for_each."
  value       = keys(aws_s3_bucket.storage)
}

output "versioning_enabled_for_env" {
  description = "Whether prod-style versioning is enabled for the selected environment."
  value       = local.versioning_enabled
}
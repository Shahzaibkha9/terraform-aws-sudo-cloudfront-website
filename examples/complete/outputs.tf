output "distribution_id" {
  description = "ID of the CloudFront distribution."
  value       = module.website.distribution_id
}

output "distribution_arn" {
  description = "ARN of the CloudFront distribution."
  value       = module.website.arn
}

output "distribution_domain_name" {
  description = "CloudFront-assigned domain name."
  value       = module.website.domain_name
}

output "bucket_name" {
  description = "Name of the origin S3 bucket."
  value       = module.website.s3_bucket_name
}

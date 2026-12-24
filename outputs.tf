output "domain_name" {
  description = "CloudFront-assigned domain name of the distribution."
  value       = aws_cloudfront_distribution.distribution.domain_name
}

output "zone_id" {
  description = "Route 53 hosted zone id for the CloudFront distribution (use with alias records)."
  value       = aws_cloudfront_distribution.distribution.hosted_zone_id
}

output "distribution_id" {
  description = "Id of the CloudFront distribution."
  value       = aws_cloudfront_distribution.distribution.id
}

output "arn" {
  description = "ARN of the CloudFront distribution."
  value       = aws_cloudfront_distribution.distribution.arn
}

output "s3_bucket_name" {
  description = "Name of the origin S3 bucket created by this module."
  value       = aws_s3_bucket.s3_cloudfront_bucket.id
}

output "s3_bucket_arn" {
  description = "ARN of the origin S3 bucket created by this module."
  value       = aws_s3_bucket.s3_cloudfront_bucket.arn
}

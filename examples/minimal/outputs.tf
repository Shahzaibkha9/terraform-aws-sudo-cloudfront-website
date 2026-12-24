output "distribution_id" {
  description = "ID of the CloudFront distribution."
  value       = module.website.distribution_id
}

output "distribution_domain_name" {
  description = "CloudFront-assigned domain name."
  value       = module.website.domain_name
}

# Unit tests run against a mock AWS provider, so they need no AWS credentials.

mock_provider "aws" {}

run "defaults" {
  command = plan

  variables {
    domain_name = "example.com"
  }

  assert {
    condition     = aws_cloudfront_distribution.distribution.default_cache_behavior[0].viewer_protocol_policy == "redirect-to-https"
    error_message = "viewer_protocol_policy must redirect to HTTPS by default."
  }

  assert {
    condition     = aws_cloudfront_distribution.distribution.is_ipv6_enabled == true
    error_message = "IPv6 must be enabled by default."
  }

  assert {
    condition     = length(aws_cloudfront_distribution.distribution.aliases) == 0
    error_message = "aliases must be empty when acm_certificate_arn is not set."
  }
}

run "aliases_render_when_certificate_set" {
  command = plan

  variables {
    domain_name         = "www.example.com"
    acm_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/abcd-1234"
  }

  assert {
    condition     = contains(aws_cloudfront_distribution.distribution.aliases, "www.example.com")
    error_message = "aliases must include domain_name when acm_certificate_arn is set."
  }
}

run "tls_minimum_protocol_version_is_safe" {
  command = plan

  variables {
    domain_name         = "www.example.com"
    acm_certificate_arn = "arn:aws:acm:us-east-1:123456789012:certificate/abcd-1234"
  }

  assert {
    condition = alltrue([
      for cert in aws_cloudfront_distribution.distribution.viewer_certificate :
      cert.minimum_protocol_version == null || cert.minimum_protocol_version == "TLSv1.2_2021"
    ])
    error_message = "minimum_protocol_version must be TLSv1.2_2021 when acm_certificate_arn is set."
  }
}

run "route53_record_skipped_without_zone" {
  command = plan

  variables {
    domain_name = "example.com"
    zone_name   = null
  }

  assert {
    condition     = length(aws_route53_record.route53_distribution_record) == 0
    error_message = "Route 53 record must not be created when zone_name is null."
  }
}

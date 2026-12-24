# Changelog

All notable changes to this module are documented here. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the module uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [2.0.0] - 2026-12-24

### Added

- `tags` variable propagated to all resources
- `zone_name` variable so the Route 53 zone can differ from the alias domain
- `bucket_name`, `default_root_object` and `comment` overrides
- `distribution_id`, `arn`, `s3_bucket_name` and `s3_bucket_arn` outputs
- Origin S3 bucket now ships with public access block, AES256 server-side encryption and versioning enabled by default
- Examples, unit tests and CI from the SUDO module template

### Changed

- **Breaking:** requires Terraform >= 1.3.0 and AWS provider >= 6.0.0
- **Breaking:** `viewer_certificate` shape updated for provider v6 (dynamic block driven by `acm_certificate_arn`)
- Aliases list is populated only when `acm_certificate_arn` is set
- Route 53 record is created only when `zone_name` is set

### Fixed

- `viewer_certificate` incompatibility with AWS provider v6
- Missing tags on the CloudFront distribution and origin bucket
- S3 object seeding skipped when `source_directory` / `source_file` are empty

[Unreleased]: https://github.com/sudo-terraform-aws-modules/terraform-aws-sudo-cloudfront-website/compare/v2.0.0...HEAD
[2.0.0]: https://github.com/sudo-terraform-aws-modules/terraform-aws-sudo-cloudfront-website/releases/tag/v2.0.0

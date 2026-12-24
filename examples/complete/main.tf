module "website" {
  source = "../../"

  domain_name         = "www.example.com"
  zone_name           = "example.com"
  acm_certificate_arn = var.acm_certificate_arn
  bucket_name         = "example-com-website"
  comment             = "example.com production distribution"
  default_root_object = "index.html"

  custom_error_response = [
    {
      error_code         = 403
      response_code      = 200
      response_page_path = "/index.html"
    },
    {
      error_code         = 404
      response_code      = 404
      response_page_path = "/404.html"
    }
  ]

  tags = {
    Environment = "prod"
    Owner       = "platform"
  }
}

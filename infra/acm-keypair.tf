# Request SSL Certificate
resource "aws_acm_certificate" "ssl_cert" {
  domain_name       = var.domain_name
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "eugenekofi-ssl-cert"
  }
}

# Create Route53 validation records
resource "aws_route53_record" "ssl_validation" {
  for_each = {
    for dvo in aws_acm_certificate.ssl_cert.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = data.aws_ssm_parameter.zone_id.value
}

# Validate the certificate
resource "aws_acm_certificate_validation" "ssl_cert_validation" {
  certificate_arn         = aws_acm_certificate.ssl_cert.arn
  validation_record_fqdns = [for record in aws_route53_record.ssl_validation : record.fqdn]
}

# Generate TLS private key
resource "tls_private_key" "ec2_key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

# Import existing EC2 Key Pair
resource "aws_key_pair" "ec2_key" {
  key_name   = var.keypair_name
  public_key = tls_private_key.ec2_key.public_key_openssh

  lifecycle {
    ignore_changes = [public_key]
    prevent_destroy = true
  }
}

# Save private key locally (optional)
resource "local_file" "private_key" {
  content  = tls_private_key.ec2_key.private_key_pem
  filename = "${path.module}/eugenekofi-key.pem"
  file_permission = "0600"
}
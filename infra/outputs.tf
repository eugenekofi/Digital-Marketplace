############ Outputs for useful information  ##############
output "security_group_id" {
  description = "The ID of the created security group"
  value       = aws_security_group.E-comApp_sg.id
}

# Output the ID of the Ubuntu AMI
output "ubuntu_ami_id" {
  value = data.aws_ami.ubuntu.id
}

# Output SSL certificate ARN
output "ssl_certificate_arn" {
  description = "ARN of the SSL certificate"
  value       = aws_acm_certificate_validation.ssl_cert_validation.certificate_arn
}

# Output ALB DNS name
output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = aws_lb.eugenekofi_alb.dns_name
}

# Output website URL
output "website_url" {
  description = "Website URL"
  value       = "https://${var.domain_name}"
}
# SSM Parameter Store Resources for us-east-1
resource "aws_ssm_parameter" "vpc_id" {
  name        = "/MyEcommApp/use1/vpc/vpc_id"
  type        = "String"
  value       = var.vpc_id
  description = "VPC ID for MyEcommApp in us-east-1"
}

resource "aws_ssm_parameter" "vpc_cidr" {
  name        = "/MyEcommApp/use1/vpc/cidr_block"
  type        = "String"
  value       = var.vpc_cidr
  description = "CIDR block for MyEcommApp VPC in us-east-1"
}

resource "aws_ssm_parameter" "subnet_ids" {
  name        = "/MyEcommApp/use1/subnet/ids"
  type        = "StringList"
  value       = var.subnet_ids
  description = "Subnet IDs for MyEcommApp in us-east-1"
}

resource "aws_ssm_parameter" "zone_id" {
  name        = "/MyEcommApp/use1/route53/zone/id"
  type        = "String"
  value       = var.zone_id
  description = "Route53 zone ID for MyEcommApp in us-east-1"
}

resource "aws_ssm_parameter" "account_id" {
  name        = "/global/aws/id"
  type        = "String"
  value       = var.account_id
  description = "AWS Account ID"
}

resource "aws_ssm_parameter" "ssl_cert_arn" {
  name        = "/MyEcommApp/ssl/ssl_cert_arn"
  type        = "String"
  value       = var.ssl_cert_arn
  description = "SSL certificate ARN for MyEcommApp"
}
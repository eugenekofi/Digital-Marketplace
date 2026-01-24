# Data for Fetching Latest Ubuntu AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical's AWS account ID
  filter {
      name   = "name"
      values = ["ubuntu/images/hvm-ssd/ubuntu-*-20.04-amd64-server-*"]
    }
  filter {
      name   = "virtualization-type"
      values = ["hvm"]
    }
}

# Get current AWS account ID
data "aws_caller_identity" "current" {}

# Fetching Data from SSM Parameter Store
data "aws_ssm_parameter" "vpc_id" {
  name            = "/MyEcommApp/use1/vpc/vpc_id"
  with_decryption = true
  depends_on      = [aws_ssm_parameter.vpc_id]
}

data "aws_ssm_parameter" "vpc_cidr" {
  name            = "/MyEcommApp/use1/vpc/cidr_block"
  with_decryption = true
  depends_on      = [aws_ssm_parameter.vpc_cidr]
}

data "aws_ssm_parameter" "subnets" {
  name            = "/MyEcommApp/use1/subnet/ids"
  with_decryption = true
  depends_on      = [aws_ssm_parameter.subnet_ids]
}

data "aws_ssm_parameter" "zone_id" {
  name            = "/MyEcommApp/use1/route53/zone/id"
  with_decryption = true
  depends_on      = [aws_ssm_parameter.zone_id]
}

data "aws_ssm_parameter" "account_id" {
  name            = "/global/aws/id"
  with_decryption = true
  depends_on      = [aws_ssm_parameter.account_id]
}

data "aws_ssm_parameter" "ssl_cert_arn" {
  name            = "/MyEcommApp/ssl/ssl_cert_arn"
  with_decryption = true
  depends_on      = [aws_ssm_parameter.ssl_cert_arn]
}
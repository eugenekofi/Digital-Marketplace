variable "vpc_id" {
  description = "VPC ID for MyEcommApp in us-east-1"
  type        = string
  default     = "vpc-0528dc4e6cbc1eb6c"
}

variable "vpc_cidr" {
  description = "CIDR block for MyEcommApp VPC in us-east-1"
  type        = string
  default     = "172.31.0.0/16"
}

variable "subnet_ids" {
  description = "Subnet IDs for MyEcommApp in us-east-1"
  type        = string
  default     = "subnet-12345,subnet-67890"
}

variable "zone_id" {
  description = "Route53 zone ID for MyEcommApp in us-east-1"
  type        = string
  default     = "Z1234567890ABC"
}

variable "account_id" {
  description = "AWS Account ID"
  type        = string
  default     = "123456789012"
}

variable "ssl_cert_arn" {
  description = "SSL certificate ARN for MyEcommApp"
  type        = string
  default     = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "waf_name" {
  description = "Name for WAF Web ACL"
  type        = string
  default     = "eugenekofi-waf"
}

variable "alb_name" {
  description = "Name for Application Load Balancer"
  type        = string
  default     = "eugenekofi-alb"
}

variable "lb_target_group" {
  description = "Name for Load Balancer Target Group"
  type        = string
  default     = "eugenekofi-tg"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_count" {
  description = "Number of EC2 instances"
  type        = number
  default     = 1
}

variable "keypair_name" {
  description = "EC2 Key Pair name"
  type        = string
  default     = "eugenekofi-key"
}

variable "instance_name" {
  description = "Name for EC2 instances"
  type        = string
  default     = "eugenekofi-server"
}

variable "domain_name" {
  description = "Domain name for Route53 record"
  type        = string
  default     = "eugenekofi.online"
}
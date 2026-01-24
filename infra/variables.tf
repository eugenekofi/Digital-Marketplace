variable "vpc_id" {
  description = "VPC ID for MyEcommApp in us-east-1"
  type        = string
  default     = "vpc-0318ea22faf76409d"
}

variable "vpc_cidr" {
  description = "CIDR block for MyEcommApp VPC in us-east-1"
  type        = string
  default     = "172.31.0.0/16"
}

variable "subnet_ids" {
  description = "Subnet IDs for MyEcommApp in us-east-1"
  type        = string
  default     = "subnet-04c35f9a20b3c9578,subnet-065f3f58fa0996b20"
}

variable "zone_id" {
  description = "Route53 zone ID for MyEcommApp in us-west-2"
  type        = string
  default     = "Z00638992HCFVRV2B1BZ1"
}

variable "account_id" {
  description = "AWS Account ID"
  type        = string
  default     = "603246038770"
}

variable "ssl_cert_arn" {
  description = "SSL certificate ARN for MyEcommApp"
  type        = string
  default     = "arn:aws:acm:us-west-2:603246038770:certificate/12345678-1234-1234-1234-123456789012"
}

variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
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
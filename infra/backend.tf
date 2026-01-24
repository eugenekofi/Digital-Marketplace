terraform {
  backend "s3" {
    bucket = "pek203500-bucket"
    key    = "devops/SOC2/s3.tfstate"
    region = "us-east-1"
    encrypt = true
  }
}

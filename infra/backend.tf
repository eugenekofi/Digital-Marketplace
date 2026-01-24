terraform {
  backend "s3" {
    bucket = "pek203500-bucket"
    key    = "devops/SOC2/s3.tfstate"
    region = "us-west-2"
    encrypt = true
  }
}

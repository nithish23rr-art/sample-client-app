terraform {
  required_version = ">= 1.7.0"

  backend "s3" {
    bucket         = "sample-client-app-tf-state-bucket"
    key            = "production/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "sample-client-app-tf-locks"
    encrypt        = true
  }
}
# Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release)

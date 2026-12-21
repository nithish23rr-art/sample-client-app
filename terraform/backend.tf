terraform {
  required_version = ">= 1.7.0"

  backend "s3" {
    bucket         = "sample-client-app-tf-state-nithishmk2026harish"
    key            = "production/terraform.tfstate"
    region         = "ap-south-1"
    use_lockfile   = true
    encrypt        = true
  }
}
# Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release)

terraform {
  required_version = ">= 1.6.0"

  backend "s3" {
    bucket         = "dod-rmf-terraform-state-kolacoder-2026"
    key            = "security/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "dod-rmf-terraform-locks"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.100"
    }
  }
}

provider "aws" {
  region  = "us-east-1"
#  profile = "security"
}
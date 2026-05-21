data "aws_caller_identity" "current" {}

module "logging" {
  source = "../../modules/logging"

  project_name = var.project_name
  environment  = var.environment
  account_id   = data.aws_caller_identity.current.account_id
}

module "vpc" {
  source = "../../modules/vpc"

  project_name         = var.project_name
  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  azs                  = var.azs
}

module "iam" {
  source = "../../modules/iam"

  project_name          = var.project_name
  environment           = var.environment
  trusted_principal_arn = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
}

module "security" {
  source = "../../modules/security"

  project_name       = var.project_name
  environment        = var.environment
  config_bucket_name = module.logging.logs_bucket_name
}
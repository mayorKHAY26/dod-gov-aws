output "account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.vpc.private_subnet_ids
}

output "logs_bucket_name" {
  value = module.logging.logs_bucket_name
}

output "cloudtrail_name" {
  value = module.logging.cloudtrail_name
}

output "cloudwatch_log_group_name" {
  value = module.logging.cloudwatch_log_group_name
}

output "security_alerts_topic_arn" {
  value = module.logging.security_alerts_topic_arn
}

#output "guardduty_detector_id" {
#  value = module.security.guardduty_detector_id
#}

output "developer_role_arn" {
  value = module.iam.developer_role_arn
}

output "cicd_role_arn" {
  value = module.iam.cicd_role_arn
}
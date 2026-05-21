output "logs_bucket_name" {
  value = aws_s3_bucket.logs.id
}

output "logs_bucket_arn" {
  value = aws_s3_bucket.logs.arn
}

output "cloudtrail_name" {
  value = aws_cloudtrail.main.name
}

output "cloudwatch_log_group_name" {
  value = aws_cloudwatch_log_group.cloudtrail.name
}

output "security_alerts_topic_arn" {
  value = aws_sns_topic.security_alerts.arn
}
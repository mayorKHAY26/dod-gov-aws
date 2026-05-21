output "guardduty_detector_id" {
  value = aws_guardduty_detector.main.id
}

output "config_recorder_name" {
  value = aws_config_configuration_recorder.main.name
}

output "config_delivery_channel_name" {
  value = aws_config_delivery_channel.main.name
}
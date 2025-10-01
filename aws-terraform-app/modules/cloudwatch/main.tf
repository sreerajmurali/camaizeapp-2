resource "aws_cloudwatch_log_group" "application_logs" {
  name              = "/aws/terraform/app"
  retention_in_days = 14
}

resource "aws_cloudwatch_metric_alarm" "high_cpu_alarm" {
  alarm_name          = "HighCPUAlarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "1"
  metric_name        = "CPUUtilization"
  namespace          = "AWS/EC2"
  period             = "60"
  statistic          = "Average"
  threshold          = "80"
  alarm_description  = "This alarm triggers when CPU utilization exceeds 80%"
  dimensions = {
    InstanceId = aws_ec2_instance.my_instance.id
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

resource "aws_cloudwatch_metric_alarm" "high_memory_alarm" {
  alarm_name          = "HighMemoryAlarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = "1"
  metric_name        = "MemoryUtilization"
  namespace          = "AWS/EC2"
  period             = "60"
  statistic          = "Average"
  threshold          = "80"
  alarm_description  = "This alarm triggers when memory utilization exceeds 80%"
  dimensions = {
    InstanceId = aws_ec2_instance.my_instance.id
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}

resource "aws_sns_topic" "alerts" {
  name = "application-alerts"
}

resource "aws_cloudwatch_log_stream" "application_log_stream" {
  log_group_name = aws_cloudwatch_log_group.application_logs.name
  name           = "application-log-stream"
}
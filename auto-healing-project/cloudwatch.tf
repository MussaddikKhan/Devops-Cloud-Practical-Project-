resource "aws_sns_topic" "alarm_pager" {
  name = "${var.project_name}-crash-pager"
}

resource "aws_cloudwatch_metric_alarm" "crash_detector" {
  alarm_name          = "${var.project_name}-ec2-crash-alarm"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 1
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 60
  statistic           = "Average"
  threshold           = 80

  alarm_actions = [aws_sns_topic.alarm_pager.arn]
}

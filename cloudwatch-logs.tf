resource "aws_cloudwatch_log_group" "default" {
  name              = "/ecs/${var.cluster_name}/${var.name}"
  retention_in_days = var.log_retention_in_days == 0 ? null : var.log_retention_in_days
}

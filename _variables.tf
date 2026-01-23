variable "name" {
  description = "Name of your ECS service"
  type        = string
}

variable "memory" {
  description = "Hard memory of the container (MiB)"
  type        = number
  default     = 512
}

variable "cpu" {
  description = "Hard limit for CPU for the container (CPU units). 0 means 'unspecified'."
  type        = number
  default     = 0
}

variable "cluster_name" {
  description = "Name or ARN of the existing ECS cluster to deploy this service to"
  type        = string
}

variable "service_role_arn" {
  description = "Existing service role ARN created by ECS cluster module (kept for backward compatibility; not used directly by this module)"
  type        = string
  default     = null
}

variable "task_role_arn" {
  description = "IAM role ARN for the task and execution role"
  type        = string
}

variable "image" {
  description = "Docker image to deploy (can be a placeholder)"
  type        = string
  default     = "dnxsolutions/nginx-hello:latest"
}

variable "vpc_id" {
  description = "VPC ID to deploy this app to (kept for backward compatibility; not used directly by this module)"
  type        = string
}

variable "alarm_sns_topics" {
  description = "SNS topic ARNs to notify on ECS service CloudWatch alarms"
  type        = list(string)
  default     = []
}

variable "log_retention_in_days" {
  description = "CloudWatch Logs retention in days. Set to 0 or null for 'never expire'."
  type        = number
  default     = 30
}

variable "desired_count" {
  description = "Desired count'."
  type        = number
  default     = 1
}

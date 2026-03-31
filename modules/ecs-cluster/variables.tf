variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs"
  type        = list(string)
}

variable "task_definition_arn" {
  description = "ECS task definition ARN"
  type        = string
}

variable "container_name" {
  description = "Container name"
  type        = string
}

variable "container_port" {
  description = "Container port"
  type        = number
}

variable "desired_count" {
  description = "Desired number of tasks"
  type        = number
}

variable "min_capacity" {
  description = "Minimum number of tasks"
  type        = number
}

variable "max_capacity" {
  description = "Maximum number of tasks"
  type        = number
}

variable "enable_autoscaling" {
  description = "Enable autoscaling"
  type        = bool
  default     = false
}

variable "security_group_id" {
  description = "Security group ID for ECS tasks"
  type        = string
}

variable "target_group_arn" {
  description = "Target group ARN for load balancer (optional)"
  type        = string
  default     = null
}

variable "execution_role_arn" {
  description = "ECS task execution role ARN"
  type        = string
  default     = null
}

variable "task_role_arn" {
  description = "ECS task role ARN"
  type        = string
  default     = null
}

variable "enable_codedeploy" {
  description = "Enable CodeDeploy integration"
  type        = bool
  default     = false
}

variable "codedeploy_role_arn" {
  description = "CodeDeploy role ARN"
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}

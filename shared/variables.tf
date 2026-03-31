# App Repo Shared Variables

variable "environment" {
  description = "Environment name (sandbox, secondary, primary)"
  type        = string
  validation {
    condition     = contains(["sandbox", "secondary", "primary"], var.environment)
    error_message = "Environment must be sandbox, secondary, or primary."
  }
}

variable "account_id" {
  description = "AWS Account ID"
  type        = string
}

variable "region" {
  description = "AWS Region"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "app"
}

variable "control_plane_account_id" {
  description = "Control plane AWS Account ID"
  type        = string
}

# Networking (from infra repo outputs)
variable "vpc_id" {
  description = "VPC ID from infra repo"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs from infra repo"
  type        = list(string)
}

# ECS Configuration
variable "container_port" {
  description = "Port exposed by container"
  type        = number
  default     = 3000
}

variable "container_image" {
  description = "ECR image URI"
  type        = string
}

variable "container_name" {
  description = "Container name in task definition"
  type        = string
  default     = "app"
}

variable "task_cpu" {
  description = "Fargate task CPU (256, 512, 1024, etc)"
  type        = string
}

variable "task_memory" {
  description = "Fargate task memory (512, 1024, 2048, etc)"
  type        = string
}

variable "desired_count" {
  description = "Desired number of tasks"
  type        = number
  default     = 2
}

variable "load_balancer_enabled" {
  description = "Enable ALB"
  type        = bool
  default     = true
}

# Tags
variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = {}
}

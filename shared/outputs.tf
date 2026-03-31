# App Repo Shared Outputs

output "ecs_cluster_id" {
  description = "ECS cluster ID"
  value       = try(module.ecs_cluster.cluster_id, null)
}

output "ecs_cluster_name" {
  description = "ECS cluster name"
  value       = try(module.ecs_cluster.cluster_name, null)
}

output "ecs_service_id" {
  description = "ECS service ID"
  value       = try(module.ecs_cluster.service_id, null)
}

output "ecs_service_name" {
  description = "ECS service name"
  value       = try(module.ecs_cluster.service_name, null)
}

output "task_definition_arn" {
  description = "Task definition ARN"
  value       = try(module.task_definition.task_definition_arn, null)
}

output "alb_dns_name" {
  description = "ALB DNS name (used for CloudFront origin)"
  value       = try(module.alb[0].lb_dns_name, null)
}

output "alb_arn" {
  description = "ALB ARN"
  value       = try(module.alb[0].lb_arn, null)
}

output "alb_target_group_arn" {
  description = "ALB target group ARN"
  value       = try(module.alb[0].target_group_arn, null)
}

output "cloudwatch_log_group" {
  description = "CloudWatch log group for ECS tasks"
  value       = try(module.ecs_cluster.cloudwatch_log_group_name, null)
}

output "environment" {
  description = "Environment name"
  value       = var.environment
}

output "account_id" {
  description = "AWS Account ID"
  value       = var.account_id
}

output "region" {
  description = "AWS Region"
  value       = var.region
}

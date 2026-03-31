output "task_definition_arn" {
  description = "ARN of the task definition"
  value       = aws_ecs_task_definition.app.arn
}

output "task_definition_family" {
  description = "Family name of the task definition"
  value       = aws_ecs_task_definition.app.family
}

output "container_name" {
  description = "Container name"
  value       = var.container_name
}

output "container_port" {
  description = "Container port"
  value       = var.container_port
}

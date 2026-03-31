# App Repo Shared Locals

locals {
  common_tags = merge(
    var.tags,
    {
      Environment = var.environment
      ManagedBy   = "Terraform"
      Project     = var.project_name
      Repository  = "02-ecs-fargate-gitflow-app"
    }
  )

  # Environment-specific ECS configurations
  env_config = {
    sandbox = {
      name                   = "sandbox"
      min_capacity           = 1
      desired_count          = 1
      max_capacity           = 2
      container_cpu          = "256"
      container_memory       = "512"
      alb_enabled            = true
      codedeploy_enabled     = true
      enable_autoscaling     = false
      log_retention_in_days  = 7
    }
    secondary = {
      name                   = "secondary"
      min_capacity           = 2
      desired_count          = 2
      max_capacity           = 4
      container_cpu          = "512"
      container_memory       = "1024"
      alb_enabled            = true
      codedeploy_enabled     = true
      enable_autoscaling     = true
      log_retention_in_days  = 14
    }
    primary = {
      name                   = "primary"
      min_capacity           = 3
      desired_count          = 3
      max_capacity           = 10
      container_cpu          = "1024"
      container_memory       = "2048"
      alb_enabled            = true
      codedeploy_enabled     = true
      enable_autoscaling     = true
      log_retention_in_days  = 30
    }
  }

  current_env = local.env_config[var.environment]

  # Naming convention
  name_prefix = "${var.project_name}-${var.environment}"

  # Environment checks
  is_production = var.environment == "primary"
  is_staging    = var.environment == "secondary"
  is_dev        = var.environment == "sandbox"
}

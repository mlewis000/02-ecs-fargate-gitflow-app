locals {
  env_config = {
    sandbox = {
      min_capacity       = 1
      desired_count      = 1
      max_capacity       = 2
      container_cpu      = "256"
      container_memory   = "512"
      enable_autoscaling = false
      codedeploy_enabled = false
      log_retention_in_days = 7
    }
    secondary = {
      min_capacity       = 2
      desired_count      = 2
      max_capacity       = 4
      container_cpu      = "512"
      container_memory   = "1024"
      enable_autoscaling = true
      codedeploy_enabled = true
      log_retention_in_days = 14
    }
    primary = {
      min_capacity       = 3
      desired_count      = 3
      max_capacity       = 10
      container_cpu      = "1024"
      container_memory   = "2048"
      enable_autoscaling = true
      codedeploy_enabled = true
      log_retention_in_days = 30
    }
  }

  current_env = local.env_config[var.environment]
  name_prefix = "${var.project_name}-${var.environment}"

  is_production = var.environment == "primary"
  is_staging    = var.environment == "secondary"
  is_dev        = var.environment == "sandbox"

  common_tags = merge(
    var.tags,
    {
      Environment = var.environment
      Project     = var.project_name
      Terraform   = true
      CreatedBy   = "Terraform"
    }
  )
}

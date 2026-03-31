# App Secondary main configuration
# Same modules as sandbox, with secondary-specific scaling

terraform {
  required_version = ">= 1.0"
}

module "security_groups" {
  source = "../modules/security-groups"

  providers = {
    aws = aws.target
  }

  name_prefix = local.name_prefix
  vpc_id      = var.vpc_id
  environment = var.environment

  tags = local.common_tags
}

module "task_definition" {
  source = "../modules/task-definition"

  providers = {
    aws = aws.target
  }

  name_prefix     = local.name_prefix
  project_name    = var.project_name
  environment     = var.environment
  container_name  = var.container_name
  container_port  = var.container_port
  container_image = var.container_image
  cpu             = local.current_env.container_cpu
  memory          = local.current_env.container_memory
  log_group_name  = aws_cloudwatch_log_group.ecs.name
  log_region      = var.region

  tags = local.common_tags
}

module "ecs_cluster" {
  source = "../modules/ecs-cluster"

  providers = {
    aws = aws.target
  }

  name_prefix        = local.name_prefix
  environment        = var.environment
  vpc_id             = var.vpc_id
  private_subnet_ids = var.private_subnet_ids
  task_definition_arn = module.task_definition.task_definition_arn
  container_name     = var.container_name
  container_port     = var.container_port
  desired_count      = local.current_env.desired_count
  min_capacity       = local.current_env.min_capacity
  max_capacity       = local.current_env.max_capacity
  enable_autoscaling = local.current_env.enable_autoscaling
  security_group_id  = module.security_groups.ecs_sg_id
  target_group_arn   = try(module.alb[0].target_group_arn, null)
  enable_codedeploy  = local.current_env.codedeploy_enabled
  execution_role_arn = null
  task_role_arn      = null

  tags = local.common_tags

  depends_on = [module.task_definition]
}

module "alb" {
  source = "../modules/alb"

  providers = {
    aws = aws.target
  }

  count = var.load_balancer_enabled ? 1 : 0

  name_prefix           = local.name_prefix
  environment           = var.environment
  vpc_id                = var.vpc_id
  subnet_ids            = var.private_subnet_ids
  target_port           = var.container_port
  target_type           = "ip"
  alb_security_group_id = module.security_groups.alb_sg_id

  tags = local.common_tags
}

module "codedeploy_app" {
  source = "../modules/codedeploy"

  providers = {
    aws = aws.target
  }

  count = local.current_env.codedeploy_enabled ? 1 : 0

  name_prefix           = local.name_prefix
  environment           = var.environment
  ecs_cluster_name      = module.ecs_cluster.cluster_name
  ecs_service_name      = module.ecs_cluster.service_name
  alb_target_group_arn  = try(module.alb[0].target_group_arn, null)
  auto_rollback_enabled = true

  tags = local.common_tags

  depends_on = [module.ecs_cluster, module.alb]
}

resource "aws_cloudwatch_log_group" "ecs" {
  provider = aws.target

  name              = "/ecs/${local.name_prefix}"
  retention_in_days = local.current_env.log_retention_in_days

  tags = local.common_tags
}

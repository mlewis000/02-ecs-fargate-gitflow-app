# CodeDeploy Application
resource "aws_codedeploy_app" "main" {
  name             = "${var.name_prefix}-app"
  compute_platform = "Server"

  tags = var.tags
}

# CodeDeploy Deployment Group for ECS
resource "aws_codedeploy_deployment_group" "ecs" {
  app_name               = aws_codedeploy_app.main.name
  deployment_group_name  = "${var.name_prefix}-dg"
  service_role_arn       = aws_iam_role.codedeploy.arn
  deployment_config_name = "CodeDeployDefault.AllAtOnce"
  deployment_type        = "BLUE_GREEN"

  auto_rollback_configuration {
    enabled = var.auto_rollback_enabled
    events  = ["DEPLOYMENT_FAILURE", "DEPLOYMENT_STOP_ON_TIMEOUT"]
  }

  deployment_style {
    deployment_type   = "BLUE_GREEN"
    deployment_option = "WITH_TRAFFIC_CONTROL"
  }

  tags = var.tags
}

# IAM Role for CodeDeploy
resource "aws_iam_role" "codedeploy" {
  name = "${var.name_prefix}-codedeploy-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "codedeploy.amazonaws.com"
        }
      }
    ]
  })

  tags = var.tags
}

# CodeDeploy policy for ECS
resource "aws_iam_role_policy_attachment" "codedeploy_ecs" {
  role       = aws_iam_role.codedeploy.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSCodeDeployRoleForECS"
}

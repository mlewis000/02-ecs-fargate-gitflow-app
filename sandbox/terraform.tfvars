# App Sandbox environment variables

environment              = "sandbox"
account_id               = "SANDBOX_ACCOUNT_ID"
control_plane_account_id = "CONTROL_PLANE_ACCOUNT_ID"
region                   = "us-east-1"
project_name             = "app"

# Networking (from infra repo outputs)
vpc_id            = "vpc-xxxxx"  # Will be replaced with actual VPC from infra repo
private_subnet_ids = ["subnet-xxxxx", "subnet-xxxxx"]

# ECS Config
container_port = 3000
container_image = "CONTROL_PLANE_ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/app:latest"  # Will be replaced with actual image
container_name = "app"
task_cpu = "256"
task_memory = "512"
desired_count = 1
load_balancer_enabled = true

tags = {
  CostCenter = "Engineering"
  Owner      = "Platform"
  Compliance = "Internal"
}

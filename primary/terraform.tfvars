# App Primary environment variables

environment              = "primary"
account_id               = "PRIMARY_ACCOUNT_ID"
control_plane_account_id = "CONTROL_PLANE_ACCOUNT_ID"
region                   = "us-east-1"
project_name             = "app"

vpc_id            = "vpc-xxxxx"
private_subnet_ids = ["subnet-xxxxx", "subnet-xxxxx"]

container_port = 3000
container_image = "CONTROL_PLANE_ACCOUNT_ID.dkr.ecr.us-east-1.amazonaws.com/app:latest"
container_name = "app"
task_cpu = "1024"
task_memory = "2048"
desired_count = 3
load_balancer_enabled = true

tags = {
  CostCenter = "Engineering"
  Owner      = "Platform"
  Compliance = "SOC2"
}

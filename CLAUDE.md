# 02-ecs-fargate-gitflow-app
- 2 repos working together
- 02-ecs-fargate-gitflow-infra deploys the underlying infra
- 02-ecs-fargate-gitflow-app deploys the aws ecs cluster and components.

# Tech Stack
- AWS
- ECS
- FARGATE
- PRIVATE ALB
- GITFLOW for DEPLOYMENTS
- TERRAFORM FOR INFRA

# Networking
- NO IGW
- 1 INTERNAL VPC
- 2 PRIVATE SUBNETS
- VPC-ORIGIN
- CDN AND WAF

Use modules where necessary and factor in we may be adding more accounts in the future, Control-plane/sandbox/secondary/primary

Control-plane will be used for building images and storing in ecr, as well as centralized secrets and parameters.

Use AWS Best Practices and Security is important.
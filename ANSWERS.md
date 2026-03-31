# Architecture Decisions & Approach

## Multi-Account Strategy
Control-plane: Building images + ECR + Secrets Manager - YES, although the build will be in a runner in github then push to ECR in Control-plane
What other accounts? (sandbox, secondary, primary - are these dev/staging/prod?) - YES
How should accounts communicate? (cross-account roles, VPC peering?) roles and VPC endpoints

## Separation of Concerns (Infra vs App Repos)
Infra repo: Just VPC/networking foundations? Yes along with anything not app related.  VPC Endpoints, Cloudfront, WAF, VPC Endpoints, Codedeploy
App repo: Everything else (ECS, ALB, services)? Yes anything tied the the app being deployed in fargate.
Should app repo be account-specific or generic modules? each repo is repsonsible for all 4 accounts. The control-plane keeps the tfstate files for the other accounts.  Each repo has its own tfstate file. should be /app/secondary /infra/secondary/ etc

## Applications & Services
What applications will run in ECS? nextjs and react
Load-balanced services or job workers? laodbalance to fargate in a blue/green deployment using codedeploy.
Any databases, caches, or dependencies? not as of yet.

## GitFlow Integration
How should branches map to deployments? WHen a pull request is created, it deploys into sandbox in an ephemral ecs cluster. and every commit/push to that prs triggers a build on the same ephemral (mapped to the PR number)
main → production, develop → staging, feature branches → sandbox? On PR merge only, triggers a Sandbox Base build (destroys the ephemeral), then once successful deploys to secondary and on success deploys to primary.
Auto-deploy or manual approval?  Only deploy in the higher envs if the lower proceeding env succeeds. Also Manual approval will be needed but through Github environments being setup.

## Secrets & Parameters Management
Centralized in Control-plane and referenced by other accounts? YES
Or replicated per account? NO

## CDN + WAF Strategy
CloudFront in front of everything? YES, the only way in to our Private setup, via VPC-Origins startight to our ALB
WAF rules for protection? Not For now
Single entry point or per-account? Yes

## Additional Considerations
[Any other important details]
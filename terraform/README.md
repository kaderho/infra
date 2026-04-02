# Terraform AWS Platform (EKS + RDS + S3 + ECR + DocumentDB)

This repository contains a production-oriented Terraform layout for AWS:

- VPC (public + private app + private db subnets, NAT)
- EKS (Managed Node Groups)
- RDS PostgreSQL
- Amazon DocumentDB
- Multiple S3 buckets (for_each)
- Multiple ECR repositories (for_each)

## Environments

- `terraform/envs/dev`
- `terraform/envs/prod`

Each environment has its own backend config and variables.

## Prerequisites

- Terraform >= 1.5
- AWS credentials configured (AWS SSO, env vars, or shared config)

## Usage

1. Create the Terraform state bucket and DynamoDB lock table (recommended) OR adjust backend to your existing ones.
2. Edit `terraform/envs/<env>/backend.tf` and replace:
   - `REPLACE_ME_terraform_state_bucket`
   - `REPLACE_ME_terraform_lock_table`
3. Deploy:

```bash
cd terraform/envs/dev
tf init
tf plan
tf apply
```

## Notes

- S3 bucket names must be globally unique; this setup generates names using account_id + region.
- Prod is configured with per-AZ NAT, private EKS endpoint, and Multi-AZ RDS.
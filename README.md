# Terraform AWS Infrastructure

This project provisions AWS infrastructure using Terraform.

## Architecture

- VPC
- Public & Private Subnets
- Internet Gateway
- Route Table
- Security Group
- EC2 Instance (Nginx)
- Terraform remote state (S3)

## Structure

```
.
├── README.md
├── checkov-report.txt
├── envs
│ ├── dev
│ │ ├── backend.tf
│ │ ├── main.tf
│ │ ├── outputs.tf
│ │ ├── terraform.tfstate
│ │ ├── terraform.tfstate.backup
│ │ ├── terraform.tfvars
│ │ └── variables.tf
│ └── prod
├── modules
│ ├── ec2
│ │ ├── main.tf
│ │ ├── outputs.tf
│ │ └── variables.tf
│ └── network
│ ├── main.tf
│ ├── outputs.tf
│ └── variables.tf
└── versions.tf
```

## Deploy

```bash
cd envs/dev

terraform init
terraform plan
terraform apply
```

## Security Scan

```
docker run --rm \
  -v $(pwd):/tf \
  bridgecrew/checkov \
  --directory /tf
```

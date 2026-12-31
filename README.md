# Week 01 — AWS Infrastructure with Terraform and GitHub Actions

A small, production-style DevOps project that provisions AWS infrastructure with Terraform and validates every change automatically with GitHub Actions.

## What this project demonstrates

- Infrastructure as Code with Terraform
- AWS VPC design with public and private subnets across two Availability Zones
- A small EC2 web server in a public subnet
- An S3 bucket for application assets with versioning and encryption
- Security groups with least-privilege ingress
- Remote-state-ready project structure
- CI checks on every pull request: `terraform fmt`, `terraform validate`, and `tflint`
- Cost awareness: small instance type, no NAT Gateway by default

## Architecture

```text
Internet
   |
Internet Gateway
   |
Public subnet (AZ-a) ---- EC2 web server (nginx)
Public subnet (AZ-b)
Private subnet (AZ-a)
Private subnet (AZ-b)

S3 bucket (versioned, encrypted) for static assets
```

## Repository structure

```text
.
├── app/                  # tiny static page served by nginx
├── docs/
│   └── INTERVIEW_NOTES.md
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── providers.tf
│   └── terraform.tfvars.example
└── .github/workflows/
    └── terraform-ci.yml
```

## How to run it

Prerequisites: Terraform >= 1.6, an AWS account, and AWS credentials configured locally.

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

When you are finished, destroy everything to avoid costs:

```bash
terraform destroy
```

## CI/CD

Every push and pull request runs:

1. `terraform fmt -check`
2. `terraform init -backend=false`
3. `terraform validate`
4. `tflint`

No AWS credentials are needed for CI validation, so the workflow is safe for public repositories and forks.

## Security notes

- SSH is not open to the world; set `allowed_ssh_cidr` to your own IP/32 if you need SSH.
- The S3 bucket blocks public access, uses server-side encryption, and has versioning enabled.
- No secrets are committed to this repository.

## What I learned

- How Terraform state, providers, variables, and outputs fit together
- Why public/private subnet separation matters
- How to validate infrastructure code in CI before applying it
- How small design choices (no NAT Gateway, small instance) control cloud cost

## Next steps

- Add remote state in S3 with DynamoDB locking
- Put the EC2 instance behind an Application Load Balancer
- Add HTTPS with ACM and Route 53

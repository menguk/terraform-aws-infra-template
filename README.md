# Terraform AWS Infrastructure Demo

This repository contains a demo of modular AWS infrastructure written in Terraform.  
The goal is to showcase production-like patterns for building reusable, scalable, and secure infrastructure as code.

> **Disclaimer:** This is a portfolio/demo project based on AWS/Terraform labs and best practices.  
> It is not connected to any real production environment or company infrastructure.

---

## 🏗 Architecture Overview

The demo infrastructure includes:

- **VPC** with public and private subnets across multiple AZs
- **Internet Gateway** and **NAT Gateway** for outbound access
- **Application Layer**
  - EC2-based application instances in an **Auto Scaling Group**
  - **Application Load Balancer (ALB)** in public subnets
- **Database Layer**
  - **RDS** (PostgreSQL) in private subnets
- **S3 bucket** for logs or artifacts
- Basic **IAM roles and policies** for instances and services

High-level flow:

1. Users access the application via the **ALB**.
2. The ALB forwards traffic to **EC2 instances** in private subnets.
3. Application instances connect to an **RDS database** in private subnets.
4. Logs and artifacts can be stored in **S3**.

---

## 📂 Repository Structure

```text
terraform-aws-infra-demo/
├── main.tf             # Root module wiring (calls VPC, EC2, RDS modules)
├── variables.tf        # Input variables for the root module
├── outputs.tf          # Root outputs (VPC ID, ALB DNS, etc.)
├── provider.tf         # AWS provider configuration
├── modules/
│   ├── vpc/            # VPC + subnets + routing
│   ├── ec2_app/        # ALB + ASG + EC2 app instances
│   └── rds/            # RDS PostgreSQL instance
└── envs/
    ├── dev/            # dev environment variables
    └── prod/           # prod environment variables


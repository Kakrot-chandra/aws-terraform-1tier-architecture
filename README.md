# AWS 1-Tier Architecture using Terraform

This project deploys a simple 1-tier web application architecture on AWS using Terraform.

## Infrastructure

- Custom VPC
- Public Subnet
- Internet Gateway
- Route Table
- Security Group
- EC2 Instance

## Application Stack

- Amazon Linux 2023
- Apache Web Server
- PHP

## Deployment Steps

```bash
terraform init
terraform plan
terraform apply

#################### DIAGRAM FLOW FOR 1TIER ARCHITECTURE #####################################

Internet
   │
Internet Gateway
   │
Public Subnet
   │
EC2 (Apache + PHP)

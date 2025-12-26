---
name: terraform-infra
description: Terraform infrastructure as code patterns, modules, state management, and workflows
version: 1.0.0
category: infrastructure
---

# Terraform Infrastructure

## When to Use

- Multi-cloud infrastructure
- Infrastructure as code (IaC)
- State-managed resources
- Modular, reusable infrastructure

## Basic Structure

```hcl
# main.tf
terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name        = "web-server"
    Environment = var.environment
  }
}
```

```hcl
# variables.tf
variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "environment" {
  description = "Environment name"
  type        = string
}
```

```hcl
# outputs.tf
output "instance_ip" {
  description = "Public IP of the instance"
  value       = aws_instance.web.public_ip
}
```

## Project Structure

```
infrastructure/
├── modules/
│   ├── vpc/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── ecs/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── environments/
│   ├── dev/
│   │   ├── main.tf
│   │   ├── terraform.tfvars
│   │   └── backend.tf
│   └── prod/
│       ├── main.tf
│       ├── terraform.tfvars
│       └── backend.tf
└── README.md
```

## Module Patterns

### Creating a Module

```hcl
# modules/vpc/main.tf
resource "aws_vpc" "main" {
  cidr_block           = var.cidr_block
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = merge(var.tags, {
    Name = var.name
  })
}

resource "aws_subnet" "public" {
  count             = length(var.public_subnets)
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.public_subnets[count.index]
  availability_zone = var.azs[count.index]

  tags = merge(var.tags, {
    Name = "${var.name}-public-${count.index + 1}"
  })
}
```

### Using a Module

```hcl
# environments/dev/main.tf
module "vpc" {
  source = "../../modules/vpc"

  name           = "dev-vpc"
  cidr_block     = "10.0.0.0/16"
  public_subnets = ["10.0.1.0/24", "10.0.2.0/24"]
  azs            = ["us-east-1a", "us-east-1b"]

  tags = {
    Environment = "dev"
    Project     = "myapp"
  }
}
```

## State Management

### Remote State (S3)

```hcl
# backend.tf
terraform {
  backend "s3" {
    bucket         = "my-terraform-state"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
}
```

### State Locking (DynamoDB)

```hcl
resource "aws_dynamodb_table" "terraform_locks" {
  name         = "terraform-locks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
```

## Data Sources

```hcl
# Get existing resources
data "aws_vpc" "existing" {
  id = "vpc-12345678"
}

data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# Use in resources
resource "aws_instance" "web" {
  ami    = data.aws_ami.amazon_linux.id
  vpc_id = data.aws_vpc.existing.id
}
```

## Quick Reference

| Command | Purpose |
|---------|---------|
| `terraform init` | Initialize working directory |
| `terraform plan` | Preview changes |
| `terraform apply` | Apply changes |
| `terraform destroy` | Destroy infrastructure |
| `terraform fmt` | Format code |
| `terraform validate` | Validate configuration |
| `terraform state list` | List resources in state |
| `terraform import` | Import existing resource |

## Variable Types

```hcl
# String
variable "name" {
  type    = string
  default = "default"
}

# Number
variable "count" {
  type    = number
  default = 1
}

# Boolean
variable "enabled" {
  type    = bool
  default = true
}

# List
variable "subnets" {
  type    = list(string)
  default = []
}

# Map
variable "tags" {
  type    = map(string)
  default = {}
}

# Object
variable "config" {
  type = object({
    name    = string
    enabled = bool
    count   = number
  })
}
```

## Loops and Conditionals

### count

```hcl
resource "aws_instance" "web" {
  count         = var.instance_count
  ami           = var.ami_id
  instance_type = var.instance_type

  tags = {
    Name = "web-${count.index + 1}"
  }
}
```

### for_each

```hcl
resource "aws_s3_bucket" "buckets" {
  for_each = toset(["logs", "data", "backups"])

  bucket = "${var.prefix}-${each.key}"
}
```

### Conditionals

```hcl
resource "aws_instance" "web" {
  count = var.create_instance ? 1 : 0
  # ...
}

resource "aws_eip" "web" {
  instance = var.create_instance ? aws_instance.web[0].id : null
}
```

## Common Pitfalls

| Pitfall | Solution |
|---------|----------|
| State conflicts | Use remote state with locking |
| Secrets in state | Use secrets manager, encrypt state |
| Drift | Run plan regularly, use CI/CD |
| Large state | Split into smaller states |
| Circular deps | Restructure, use depends_on |

## Related Skills

- `cdk-architect` - AWS CDK alternative
- `docker-compose` - Container orchestration
- `ci-cd` - Terraform in pipelines

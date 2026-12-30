terraform {
  cloud {
    organization = "tf-tuto-organization"
    workspaces {
      project = "learn tf"
      name    = "hashicorp-terraform-aws-tutorial"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>5.92"
    }
  }

  required_version = ">= 1.2"
}

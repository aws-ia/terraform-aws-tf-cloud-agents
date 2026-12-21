terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.14.0, < 7.0.0"
    }
  }
}


provider "aws" {
  region = local.region
}

provider "tfe" {
  token = var.tfe_token
}
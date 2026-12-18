terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0, < 6.0.0"
    }

    tfe = {
      source  = "hashicorp/tfe"
      version = ">= 0.54"
    }
  }

  provider_meta "aws" {
    user_agent = ["AWS/1.0 aws-ia/tf-cloud-agents:0.0.2"]
  }
}

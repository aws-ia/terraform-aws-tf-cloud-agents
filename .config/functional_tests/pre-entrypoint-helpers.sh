#!/bin/bash
# Runs before functional tests (with AWS credentials available).
# Fetches the test tfvars (incl. the HCP Terraform token) from SSM in the spoke account.
# terraform test reads tests/terraform.auto.tfvars for every run that declares the variables.
set -euo pipefail

echo "Executing Pre-Entrypoint Helpers"

# Region holding the SSM parameter (independent of the test region).
SSM_REGION="${ABP_SECRETS_REGION:-us-west-2}"

echo "Get *.tfvars from SSM parameter"
aws ssm get-parameter \
  --name "/abp/hcp/functional/terraform_test.tfvars" \
  --with-decryption \
  --query "Parameter.Value" \
  --output "text" \
  --region "${SSM_REGION}" > ./tests/terraform.auto.tfvars

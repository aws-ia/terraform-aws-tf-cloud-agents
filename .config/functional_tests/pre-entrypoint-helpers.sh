#!/bin/bash
# Runs before functional tests (with AWS credentials available).
# Fetches the HCP Terraform token and test tfvars from the functional-test (spoke) account.
#
# ABP v2 runs this script as its own workflow step, so plain `export` does not reach
# `terraform test`. Files written to the workspace persist, and env vars must go
# through $GITHUB_ENV.
set -euo pipefail

echo "Executing Pre-Entrypoint Helpers"

# Region holding the secret and SSM parameter (independent of the test region).
SECRETS_REGION="${ABP_SECRETS_REGION:-us-west-2}"

#********** TFC Env Vars *************
echo "Load env vars"
TFE_TOKEN=$(aws secretsmanager get-secret-value \
  --secret-id "abp/hcp/token" \
  --region "${SECRETS_REGION}" \
  --query "SecretString" \
  --output text)
echo "::add-mask::${TFE_TOKEN}"
if [ -n "${GITHUB_ENV:-}" ]; then
  echo "TFE_TOKEN=${TFE_TOKEN}" >> "${GITHUB_ENV}"
else
  export TFE_TOKEN
fi

#********** Get tfvars from SSM *************
echo "Get *.tfvars from SSM parameter"
aws ssm get-parameter \
  --name "/abp/hcp/functional/terraform_test.tfvars" \
  --with-decryption \
  --query "Parameter.Value" \
  --output "text" \
  --region "${SECRETS_REGION}" > ./tests/terraform.auto.tfvars

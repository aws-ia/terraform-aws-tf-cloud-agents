#!/bin/bash
# Runs after functional tests (cleanup).
# Use this for: removing build artifacts, cleaning up terraform.auto.tfvars.
echo "Executing Post-Entrypoint Helpers"
rm -f ./tests/terraform.auto.tfvars

# Changelog

All notable changes to this module are documented here. Each release's heading must match the
`VERSION` file (e.g. `## [v0.1.0]`): Publication checks for it before tagging.

## [Unreleased]

## [v0.1.0]

### Added

- `cpu_architecture` input (`X86_64` default, or `ARM64` for Graviton Fargate) (#50).

### Changed

- **Breaking:** requires AWS provider v6 (`hashicorp/aws >= 6.14.0, < 7.0.0`) (#39, #49).
- `terraform-aws-modules/ecs` bumped to v6.6.1; the cluster's capacity providers now come from
  `default_capacity_provider_strategy` (same 50/50 Fargate / Fargate Spot default) (#49).
- `data.aws_region.region` in place of the deprecated `.name` (#49).
- CI and release moved to ABP v2 (`ci.yml`, `publication.yml`); functional-test inputs come from
  the SSM tfvars (#46, #47).

## [v0.0.2]

### Added

- Input to assign a public IP to the agent tasks (#33).

### Changed

- Pre-commit hook updates (#35).

## [v0.0.1]

### Added

- Initial release: HCP Terraform / Terraform Enterprise agents on Amazon ECS Fargate.

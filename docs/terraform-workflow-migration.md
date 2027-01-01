# Terraform workflow migration

Status: staged; validation passed before the latest configuration changes; plan/apply not enabled.

The previous `.github/workflows/release.yml` applies Terraform automatically on pushes to `main`. It is being replaced by separate validate, plan, and manually authorized apply workflows.

## Prerequisites before enabling

1. Confirm that the `flmesh` GitHub organization permits the pinned UGNS reusable actions/workflows, and separately configure an Actions policy exception for `.github/workflows/labeler.yml` on public repositories if `pull_request_target` is restricted. The UGNS organization policy does **not** extend to `flmesh`.
2. Establish **Florida Mesh** organization or repository Actions variables: `AWS_TERRAFORM_BROKER_PLAN_ROLE_ARN`, `AWS_TERRAFORM_STATE_PLAN_ROLE_ARN`, `AWS_TERRAFORM_WORKLOAD_PLAN_ROLE_ARN`, `AWS_TERRAFORM_BROKER_DEPLOY_ROLE_ARN`, `AWS_TERRAFORM_STATE_DEPLOY_ROLE_ARN`, and `AWS_TERRAFORM_WORKLOAD_DEPLOY_ROLE_ARN`. Confirm that cross-account role trust authorizes the `flmesh/areyoumeshingwith.us` OIDC identity with separate planning/deployment permissions.
3. Configure the repository secret `TERRAFORM_PLAN_ARTIFACT_PASSWORD` for encrypted saved plans in this public repository. Do not expose UGNS organization secrets across organization boundaries.
4. Create the `terraform-deploy` environment with required human reviewers. Preserve independent AWS administrative access.
5. The generated `terraform/.terraform.lock.hcl` is committed with the selected providers. The previous `.gitignore` exclusion has been removed in this PR. The shared workflows use `terraform init -lockfile=readonly`, so validation and planning cannot succeed without a consistent lock file.
6. Verify the existing Terraform S3 state at `ugns-use1-terraform-state` and the repository's actual state key before any migration, plan, or deployment. This change preserves the bucket and repository-specific backend key but replaces the old cross-account assume-role setting with the `terraform-state` profile. Confirm the state role can access the existing bucket and locks; do not initialize a fresh, unrelated state or apply resources as new infrastructure.
7. Add the repository labels `terraform`, `github-actions`, `blog`, `documentation`, `authors`, `renovate`, `major-update`, `security`, and `dependabot` if missing. Review Mergify's actual Amplify preview check name and rules once checks can run.
8. After the GitHub Actions plan limitation ends (expected after January 1, 2027, or earlier if the plan is upgraded), validate branch protections, workflow permissions, Mergify queue behavior, and Terraform output. Only then set `TERRAFORM_ENABLED=true` to enable plan/apply jobs.

## Execution and security

- Validation does not require AWS credentials and uses the committed provider lock file.
- Both Mergify queues require at least one approving review, without an author exception.
- The AWS provider defaults to `terraform-workload`; administrators can override it using `TF_VAR_aws_profile` or `-var=aws_profile=PROFILE`. The backend separately uses `terraform-state`.
- Plan is never a deployment. PR plans (same-repository branches only) do not publish saved artifacts. Push/dispatch plans may publish encrypted artifacts.
- Apply is manual only, consumes a saved plan from the matching commit/run/attempt, and requires approval through `terraform-deploy`.
- Public-fork PRs must not receive AWS roles or repository secrets.
- Mergify queues are not automatic deployment authorization, and Renovate is not permitted to auto-merge.
- This configuration does not merge a PR, execute Terraform, migrate state, or change organization-wide variables.

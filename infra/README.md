# infra — blog.kubernerdes.com

OpenTofu for hosting the Hugo site: private S3 bucket → CloudFront (OAC, ACM cert, index rewrite
function) → Route 53 alias in the existing `kubernerdes.com` zone, plus a GitHub OIDC deploy role.

## Apply

Needs credentials that can manage S3, CloudFront, ACM, IAM and Route 53. The bucket
`blog.kubernerdes.com` already existed and is adopted via `import` blocks in `main.tf`.

```bash
cd infra
tofu init
tofu plan  -var aws_profile=<admin-profile>
tofu apply -var aws_profile=<admin-profile>
```

If the account already has the GitHub OIDC provider (`token.actions.githubusercontent.com`),
add `-var create_github_oidc_provider=false`.

## Wire up GitHub Actions

```bash
gh variable set AWS_DEPLOY_ROLE_ARN        --body "$(tofu output -raw deploy_role_arn)"
gh variable set S3_BUCKET                  --body "$(tofu output -raw bucket_name)"
gh variable set CLOUDFRONT_DISTRIBUTION_ID --body "$(tofu output -raw cloudfront_distribution_id)"
```

## Notes

- State is local for now (gitignored). Follow-up: move to an S3 backend.
- Cost: S3 + CloudFront PriceClass_100 for a small blog is typically well under $1/month,
  plus the existing Route 53 zone.

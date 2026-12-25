variable "region" {
  description = "Region for the S3 bucket."
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "AWS CLI profile to use (null = default credential chain)."
  type        = string
  default     = null
}

variable "domain_name" {
  description = "Fully qualified site name."
  type        = string
  default     = "blog.kubernerdes.com"
}

variable "bucket_name" {
  description = "Existing S3 bucket for the site content (imported)."
  type        = string
  default     = "blog.kubernerdes.com"
}

variable "hosted_zone_name" {
  description = "Existing public Route 53 zone the site record goes in."
  type        = string
  default     = "kubernerdes.com"
}

variable "github_repo" {
  description = "owner/repo allowed to deploy via GitHub OIDC."
  type        = string
  default     = "cloudxabide/blog.kubernerdes.com"
}

variable "github_owner_id" {
  description = "Numeric GitHub user/org id (gh api users/<owner> -q .id)."
  type        = string
  default     = "47249757"
}

variable "github_repo_id" {
  description = "Numeric GitHub repo id (gh api repos/<owner>/<repo> -q .id)."
  type        = string
  default     = "1511724537"
}

variable "create_github_oidc_provider" {
  description = "Set false if token.actions.githubusercontent.com already exists as an IAM OIDC provider in this account."
  type        = bool
  default     = true
}

variable "monthly_budget_usd" {
  description = "Monthly budget limit in USD."
  type        = string
  default     = "20"
}

variable "budget_alert_email" {
  description = "Where budget alerts are sent. Set in terraform.tfvars (gitignored)."
  type        = string
}

variable "budget_scope_to_project_tag" {
  description = "true = only count resources tagged Project=<domain> (requires activating the Project cost allocation tag in Billing); false = whole account."
  type        = bool
  default     = false
}

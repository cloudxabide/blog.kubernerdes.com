# Monthly cost guardrail. Alerts only; nothing is shut off automatically.
resource "aws_budgets_budget" "monthly" {
  name         = "${replace(var.domain_name, ".", "-")}-monthly"
  budget_type  = "COST"
  limit_amount = var.monthly_budget_usd
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  dynamic "cost_filter" {
    for_each = var.budget_scope_to_project_tag ? [1] : []
    content {
      name   = "TagKeyValue"
      values = ["user:Project$${var.domain_name}"]
    }
  }

  # Heads-up once actual spend passes 80%.
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 80
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.budget_alert_email]
  }

  # Early warning when AWS forecasts the month will exceed the limit.
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.budget_alert_email]
  }
}

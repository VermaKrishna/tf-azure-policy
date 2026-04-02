##############################################################################
# Module: azure-policy-diagnostic-settings
# Reusable module — no provider, no backend. Called from root repo.
##############################################################################

# ---------------------------------------------------------------------------
# Custom Policy Definition
# ---------------------------------------------------------------------------
resource "azurerm_policy_definition" "diagnostic_settings" {
  name         = var.policy_name
  policy_type  = "Custom"
  mode         = var.policy_mode
  display_name = var.policy_display_name
  description  = var.policy_description

  metadata = jsonencode({
    version  = var.policy_version
    category = var.policy_category
  })

  policy_rule = templatefile("${path.module}/policies/policy_rule.tpl", {
    resource_type = var.resource_type
  })

  parameters = templatefile("${path.module}/policies/policy_parameters.tpl", {
    default_effect = var.policy_effect
  })
}

# ---------------------------------------------------------------------------
# Policy Assignment (subscription scope)
# ---------------------------------------------------------------------------
resource "azurerm_subscription_policy_assignment" "diagnostic_settings" {
  name                 = "${var.policy_name}-assignment"
  subscription_id      = var.subscription_id
  policy_definition_id = azurerm_policy_definition.diagnostic_settings.id
  display_name         = "${var.policy_display_name} - Assignment"
  enforce              = var.enforce_policy

  parameters = jsonencode({
    effect = {
      value = var.policy_effect
    }
  })

  non_compliance_message {
    content = var.non_compliance_message
  }
}

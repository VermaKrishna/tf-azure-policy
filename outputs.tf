##############################################################################
# Module Outputs
##############################################################################

output "policy_definition_id" {
  description = "The ID of the custom policy definition"
  value       = azurerm_policy_definition.diagnostic_settings.id
}

output "policy_assignment_id" {
  description = "The ID of the policy assignment"
  value       = azurerm_subscription_policy_assignment.diagnostic_settings.id
}

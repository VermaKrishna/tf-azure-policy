##############################################################################
# Module Variables
##############################################################################

variable "subscription_id" {
  description = "Target subscription ID for the policy assignment"
  type        = string
}

variable "policy_name" {
  description = "Unique name for the policy definition"
  type        = string
  default     = "require-diagnostic-settings"
}

variable "policy_display_name" {
  description = "Human-readable display name"
  type        = string
  default     = "Require Diagnostic Settings"
}

variable "policy_description" {
  description = "Description of the policy"
  type        = string
  default     = "Ensures diagnostic settings (logs/metrics) are enabled on the target resource type."
}

variable "policy_mode" {
  description = "Policy mode: All or Indexed"
  type        = string
  default     = "Indexed"
}

variable "policy_version" {
  description = "Policy metadata version"
  type        = string
  default     = "1.0.0"
}

variable "policy_category" {
  description = "Policy metadata category"
  type        = string
  default     = "Monitoring"
}

variable "policy_effect" {
  description = "Default effect: Audit, Deny, AuditIfNotExists, or DeployIfNotExists"
  type        = string
  default     = "AuditIfNotExists"

  validation {
    condition     = contains(["Audit", "Deny", "AuditIfNotExists", "DeployIfNotExists", "Disabled"], var.policy_effect)
    error_message = "Must be Audit, Deny, AuditIfNotExists, DeployIfNotExists, or Disabled."
  }
}

variable "resource_type" {
  description = "Azure resource type to enforce diagnostic settings on (e.g. Microsoft.Sql/servers/databases)"
  type        = string
}

variable "enforce_policy" {
  description = "Whether the assignment is enforced or audit-only"
  type        = bool
  default     = true
}

variable "non_compliance_message" {
  description = "Message shown when a resource is non-compliant"
  type        = string
  default     = "Diagnostic settings (logs and metrics) must be enabled on this resource."
}

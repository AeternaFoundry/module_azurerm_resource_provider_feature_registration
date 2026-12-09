variable "resource_provider_feature_registrations" {
  description = <<EOT
Map of resource_provider_feature_registrations, attributes below
Required:
    - name
    - provider_name
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    name          = string
    provider_name = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resource_provider_feature_registrations : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


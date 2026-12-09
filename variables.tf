variable "portal_dashboard_lookup" {
  description = <<EOT
Map of portal_dashboard_lookup, attributes below
Required:
    - resource_group_name
Optional:
    - dashboard_properties
    - display_name
    - name
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    resource_group_name  = string
    dashboard_properties = optional(string)
    display_name         = optional(string)
    name                 = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.portal_dashboard_lookup : (
        v.name == null || ((length(v.name) >= 0 && length(v.name) <= 160) && (can(regex("^[-\\w]+$", v.name))))
      )
    ])
    error_message = "all of: must be between 0 and 160 characters; may only contain alphanumeric and hyphen characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.portal_dashboard_lookup : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.portal_dashboard_lookup : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.portal_dashboard_lookup : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.portal_dashboard_lookup : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.portal_dashboard_lookup : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
}


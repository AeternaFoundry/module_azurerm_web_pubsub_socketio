variable "web_pubsub_socketios" {
  description = <<EOT
Map of web_pubsub_socketios, attributes below
Required:
    - location
    - name
    - resource_group_name
    - sku (block):
        - capacity (optional)
        - name (required)
Optional:
    - aad_auth_enabled
    - live_trace_connectivity_logs_enabled
    - live_trace_enabled
    - live_trace_http_request_logs_enabled
    - live_trace_messaging_logs_enabled
    - local_auth_enabled
    - public_network_access
    - service_mode
    - tags
    - tls_client_cert_enabled
    - identity (block):
        - identity_ids (optional)
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location                             = string
    name                                 = string
    resource_group_name                  = string
    aad_auth_enabled                     = optional(bool)
    live_trace_connectivity_logs_enabled = optional(bool)
    live_trace_enabled                   = optional(bool)
    live_trace_http_request_logs_enabled = optional(bool)
    live_trace_messaging_logs_enabled    = optional(bool)
    local_auth_enabled                   = optional(bool)
    public_network_access                = optional(string)
    service_mode                         = optional(string)
    tags                                 = optional(map(string))
    tls_client_cert_enabled              = optional(bool)
    sku = object({
      capacity = optional(number)
      name     = string
    })
    identity = optional(object({
      identity_ids = optional(set(string))
      type         = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        can(regex("^[a-zA-Z][-a-zA-Z0-9]{1,61}[a-zA-Z0-9]$", v.name))
      )
    ])
    error_message = "The web pubsub name can contain only letters, numbers and hyphens. The first character must be a letter. The last character must be a letter or number. The value must be between 3 and 63 characters long."
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        contains(["Free_F1", "Standard_S1", "Premium_P1", "Premium_P2"], v.sku.name)
      )
    ])
    error_message = "must be one of: \"Free_F1\", \"Standard_S1\", \"Premium_P1\", \"Premium_P2\""
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        v.sku.capacity == null || (contains([1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000], v.sku.capacity))
      )
    ])
    error_message = "must be one of: 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 20, 30, 40, 50, 60, 70, 80, 90, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        v.identity == null || (contains(["UserAssigned", "SystemAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\", \"SystemAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        v.identity == null || (v.identity.identity_ids == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        v.public_network_access == null || (contains(["Enabled", "Disabled"], v.public_network_access))
      )
    ])
    error_message = "must be one of: \"Enabled\", \"Disabled\""
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        v.service_mode == null || (contains(["Default", "Serverless"], v.service_mode))
      )
    ])
    error_message = "must be one of: \"Default\", \"Serverless\""
  }
  validation {
    condition = alltrue([
      for k, v in var.web_pubsub_socketios : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}


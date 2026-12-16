variable "api_management_identity_provider_aadb2cs" {
  description = <<EOT
Map of api_management_identity_provider_aadb2cs, attributes below
Required:
    - allowed_tenant
    - api_management_name
    - authority
    - client_id
    - client_secret (or both of the two fields below)
    - client_secret_key_vault_id (with client_secret_key_vault_secret_name, reads client_secret from Key Vault instead)
    - client_secret_key_vault_secret_name (with client_secret_key_vault_id, reads client_secret from Key Vault instead)
    - resource_group_name
    - signin_policy
    - signin_tenant
    - signup_policy
Optional:
    - client_library
    - password_reset_policy
    - profile_editing_policy
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    allowed_tenant                      = string
    api_management_name                 = string
    authority                           = string
    client_id                           = string
    client_secret                       = optional(string)
    client_secret_key_vault_id          = optional(string)
    client_secret_key_vault_secret_name = optional(string)
    resource_group_name                 = string
    signin_policy                       = string
    signin_tenant                       = string
    signup_policy                       = string
    client_library                      = optional(string)
    password_reset_policy               = optional(string)
    profile_editing_policy              = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        v.client_secret != null || (v.client_secret_key_vault_id != null && v.client_secret_key_vault_secret_name != null)
      )
    ])
    error_message = "must set client_secret, or both client_secret_key_vault_id and client_secret_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        (v.client_secret_key_vault_id == null) == (v.client_secret_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both client_secret_key_vault_id and client_secret_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.client_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        v.client_secret == null || (length(v.client_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        length(v.allowed_tenant) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        length(v.signin_tenant) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        length(v.authority) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        length(v.signup_policy) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        length(v.signin_policy) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        v.client_library == null || (length(v.client_library) >= 0 && length(v.client_library) <= 16)
      )
    ])
    error_message = "must be between 0 and 16 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        v.profile_editing_policy == null || (length(v.profile_editing_policy) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_identity_provider_aadb2cs : (
        v.password_reset_policy == null || (length(v.password_reset_policy) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}


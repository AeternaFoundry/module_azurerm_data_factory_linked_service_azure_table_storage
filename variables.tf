variable "data_factory_linked_service_azure_table_storages" {
  description = <<EOT
Map of data_factory_linked_service_azure_table_storages, attributes below
Required:
    - connection_string (or both of the two fields below)
    - connection_string_key_vault_id (with connection_string_key_vault_secret_name, reads connection_string from Key Vault instead)
    - connection_string_key_vault_secret_name (with connection_string_key_vault_id, reads connection_string from Key Vault instead)
    - data_factory_id
    - name
Optional:
    - additional_properties
    - annotations
    - description
    - integration_runtime_name
    - parameters
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    connection_string                       = optional(string)
    connection_string_key_vault_id          = optional(string)
    connection_string_key_vault_secret_name = optional(string)
    data_factory_id                         = string
    name                                    = string
    additional_properties                   = optional(map(string))
    annotations                             = optional(list(string))
    description                             = optional(string)
    integration_runtime_name                = optional(string)
    parameters                              = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_azure_table_storages : (
        v.connection_string != null || (v.connection_string_key_vault_id != null && v.connection_string_key_vault_secret_name != null)
      )
    ])
    error_message = "must set connection_string, or both connection_string_key_vault_id and connection_string_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_azure_table_storages : (
        (v.connection_string_key_vault_id == null) == (v.connection_string_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both connection_string_key_vault_id and connection_string_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_azure_table_storages : (
        !can(regex("^[-.+?/<>*%&:\\\\]+$", v.name))
      )
    ])
    error_message = "any of '-' '.', '+', '?', '/', '<', '>', '*', '%', '&', ':', '\\', are not allowed"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_azure_table_storages : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_azure_table_storages : (
        v.connection_string == null || (length(v.connection_string) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_azure_table_storages : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_linked_service_azure_table_storages : (
        v.integration_runtime_name == null || (length(v.integration_runtime_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
}


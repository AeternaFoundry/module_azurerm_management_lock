variable "management_locks" {
  description = <<EOT
Map of management_locks, attributes below
Required:
    - lock_level
    - name
    - scope
Optional:
    - notes
EOT

  type = map(object({
    lock_level = string
    name       = string
    scope      = string
    notes      = optional(string)
  }))
  validation {
    condition = alltrue([
      for k, v in var.management_locks : (
        (can(regex("[A-Za-z0-9-_]", v.name))) && (length(v.name) >= 0 && length(v.name) <= 259)
      )
    ])
    error_message = "all of: can only consist of alphanumeric characters, dashes and underscores; must be between 0 and 259 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.management_locks : (
        contains(["CanNotDelete", "ReadOnly"], v.lock_level)
      )
    ])
    error_message = "must be one of: CanNotDelete, ReadOnly"
  }
  validation {
    condition = alltrue([
      for k, v in var.management_locks : (
        v.notes == null || (length(v.notes) >= 0 && length(v.notes) <= 512)
      )
    ])
    error_message = "must be between 0 and 512 characters"
  }
}


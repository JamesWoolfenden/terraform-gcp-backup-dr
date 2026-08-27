variable "backup_vault_id" {
  type        = string
  description = "Identifier of the backup vault"

  validation {
    condition     = can(regex("^[a-z][-a-z0-9]{0,62}$", var.backup_vault_id))
    error_message = "var.backup_vault_id must be lowercase and start with a letter"
  }
}

variable "location" {
  type        = string
  description = "Region of the backup vault"
  default     = "europe-west2"

  validation {
    condition     = length(trimspace(var.location)) > 0
    error_message = "var.location must be a non-empty string"
  }
}

variable "kms_key_name" {
  type        = string
  description = "Resource name of the Cloud KMS key used to encrypt backups and restored disks (CMEK)"

  validation {
    condition     = length(trimspace(var.kms_key_name)) > 0
    error_message = "var.kms_key_name must be a non-empty string"
  }
}

variable "minimum_enforced_retention_duration" {
  type        = string
  description = "Minimum period a backup cannot be deleted for, in seconds with an s suffix"
  default     = "2419200s"

  validation {
    condition     = can(regex("^[0-9]+s$", var.minimum_enforced_retention_duration))
    error_message = "var.minimum_enforced_retention_duration must be a duration in seconds, e.g. 2419200s"
  }

  validation {
    condition     = tonumber(trimsuffix(var.minimum_enforced_retention_duration, "s")) >= 604800
    error_message = "var.minimum_enforced_retention_duration must be at least 604800s (7 days)"
  }
}

variable "description" {
  type        = string
  description = "Description of the backup vault"
  default     = "Managed by Terraform"

  validation {
    condition     = length(trimspace(var.description)) > 0
    error_message = "var.description must be a non-empty string"
  }
}

variable "data_source_id" {
  type        = string
  description = "Data source the restore reads from, required when var.backup_id is set"
  default     = ""

  validation {
    condition     = var.data_source_id == "" || can(regex("^[a-z0-9][-a-z0-9_]*$", var.data_source_id))
    error_message = "var.data_source_id must be a data source identifier"
  }
}

variable "backup_id" {
  type        = string
  description = "Backup restored into a new Compute Engine instance, empty to create the vault only"
  default     = ""

  validation {
    condition     = var.backup_id == "" || can(regex("^[a-z0-9][-a-z0-9_]*$", var.backup_id))
    error_message = "var.backup_id must be a backup identifier"
  }
}

variable "restored_instance_name" {
  type        = string
  description = "Name of the restored Compute Engine instance"
  default     = "restored-instance"

  validation {
    condition     = can(regex("^[a-z][-a-z0-9]{0,62}$", var.restored_instance_name))
    error_message = "var.restored_instance_name must be lowercase and start with a letter"
  }
}

variable "restored_instance_machine_type" {
  type        = string
  description = "Machine type of the restored Compute Engine instance, required when var.backup_id is set"
  default     = ""

  validation {
    condition     = var.restored_instance_machine_type == "" || can(regex("^[a-z0-9]+-[a-z0-9-]+$", var.restored_instance_machine_type))
    error_message = "var.restored_instance_machine_type must be a machine type, e.g. e2-standard-2 or n2-custom-4-16384"
  }
}

variable "network" {
  type        = string
  description = "Self-link of the network the restored instance attaches to"
  default     = ""

  validation {
    condition     = var.network == "" || can(regex("^(projects/|https://)", var.network))
    error_message = "var.network must be a network self-link"
  }
}

variable "subnetwork" {
  type        = string
  description = "Self-link of the subnetwork the restored instance attaches to"
  default     = ""

  validation {
    condition     = var.subnetwork == "" || can(regex("^(projects/|https://)", var.subnetwork))
    error_message = "var.subnetwork must be a subnetwork self-link"
  }
}

variable "labels" {
  type        = map(string)
  description = "Labels applied to the backup vault"
  default     = {}

  validation {
    condition     = alltrue([for k, v in var.labels : can(regex("^[a-z][a-z0-9_-]{0,62}$", k))])
    error_message = "var.labels keys must be lowercase and start with a letter"
  }
}

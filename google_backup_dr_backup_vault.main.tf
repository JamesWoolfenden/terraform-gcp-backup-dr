resource "google_backup_dr_backup_vault" "main" {
  backup_vault_id                            = var.backup_vault_id
  location                                   = var.location
  description                                = var.description
  backup_minimum_enforced_retention_duration = var.minimum_enforced_retention_duration
  access_restriction                         = "WITHIN_ORGANIZATION"
  force_update                               = false
  ignore_inactive_datasources                = false

  encryption_config {
    kms_key_name = var.kms_key_name
  }

  labels = var.labels
}

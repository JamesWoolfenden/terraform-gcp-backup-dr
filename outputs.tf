output "backup_vault_id" {
  value       = google_backup_dr_backup_vault.main.id
  description = "ID of the backup vault"
}

output "backup_vault_name" {
  value       = google_backup_dr_backup_vault.main.name
  description = "Resource name of the backup vault"
}

output "service_account" {
  value       = google_backup_dr_backup_vault.main.service_account
  description = "Service account the backup vault uses to access the CMEK key"
}

output "restore_workload_id" {
  value       = one(google_backup_dr_restore_workload.main[*].id)
  description = "ID of the restore workload, null when var.backup_id is unset"
}

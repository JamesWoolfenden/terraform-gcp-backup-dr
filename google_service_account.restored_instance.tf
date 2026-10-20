resource "google_service_account" "restored_instance" {
  count = var.backup_id != "" && var.restored_instance_service_account_email == "" ? 1 : 0

  account_id   = "${var.restored_instance_name}-sa"
  display_name = "Restored instance service account for ${var.restored_instance_name}"

  lifecycle {
    precondition {
      condition     = length("${var.restored_instance_name}-sa") <= 30
      error_message = "var.restored_instance_name is too long to derive a service account id (\"${var.restored_instance_name}-sa\" exceeds GCP's 30-character limit); shorten it or set var.restored_instance_service_account_email explicitly."
    }
  }
}

resource "google_kms_crypto_key" "backupdr" {
  name            = "backupdr-key"
  key_ring        = google_kms_key_ring.backupdr.id
  rotation_period = "2592000s"

  # Must outlast the backup vault's minimum enforced retention so an accidental
  # key-version destroy can be cancelled while the backups it protects are still
  # immutable.
  destroy_scheduled_duration = "7776000s"

  lifecycle {
    prevent_destroy = true
  }
}

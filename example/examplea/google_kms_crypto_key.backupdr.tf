resource "google_kms_crypto_key" "backupdr" {
  name            = "backupdr-key"
  key_ring        = google_kms_key_ring.backupdr.id
  rotation_period = "2592000s"

  lifecycle {
    prevent_destroy = true
  }
}

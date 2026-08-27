# Restored instance disks are encrypted by the Compute Engine service agent, not
# by the Backup and DR service agent, so it needs its own grant on the same key.
resource "google_kms_crypto_key_iam_member" "compute_service_agent" {
  crypto_key_id = google_kms_crypto_key.backupdr.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:service-${data.google_project.current.number}@compute-system.iam.gserviceaccount.com"
}

resource "google_kms_key_ring" "backupdr" {
  name     = "backupdr-keyring"
  location = "europe-west2"
}

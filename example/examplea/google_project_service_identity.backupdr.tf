resource "google_project_service_identity" "backupdr" {
  provider = google-beta
  service  = "backupdr.googleapis.com"
}

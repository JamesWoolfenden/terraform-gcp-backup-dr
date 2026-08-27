# holden:ignore:HLD_TF_026 — examples intentionally use ../../ to reference the local module root
# holden:ignore:HLD_TF_065: for expansion
module "backup_dr" {
  source          = "../../"
  backup_vault_id = "example-vault"
  location        = local.location
  kms_key_name    = google_kms_crypto_key.backupdr.id

  labels = {
    owner = "holden"
  }

  depends_on = [
    google_kms_crypto_key_iam_member.backupdr_service_agent,
    google_kms_crypto_key_iam_member.compute_service_agent,
  ]
}

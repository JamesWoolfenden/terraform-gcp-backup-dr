# Cloud KMS IAM grants are eventually consistent; the vault calls the CMEK
# immediately on creation, so a first apply from a clean state can otherwise
# fail with a permission error on a configuration that is entirely correct.
resource "time_sleep" "kms_iam_propagation" {
  depends_on = [
    google_kms_crypto_key_iam_member.backupdr_service_agent,
    google_kms_crypto_key_iam_member.compute_service_agent,
  ]

  create_duration = "60s"
}

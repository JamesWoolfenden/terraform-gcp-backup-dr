locals {
  # The Backup and DR vault and its CMEK key ring must share a region: Backup
  # and DR rejects the CMEK linkage at vault-creation time otherwise.
  location = "europe-west2"
}

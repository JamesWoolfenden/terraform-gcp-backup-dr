resource "google_backup_dr_restore_workload" "main" {
  count = var.backup_id == "" ? 0 : 1

  location        = var.location
  backup_vault_id = google_backup_dr_backup_vault.main.backup_vault_id
  data_source_id  = var.data_source_id
  backup_id       = var.backup_id

  compute_instance_restore_properties {
    name         = var.restored_instance_name
    machine_type = var.restored_instance_machine_type

    instance_encryption_key {
      kms_key_name = var.kms_key_name
    }

    network_interfaces {
      network    = var.network
      subnetwork = var.subnetwork
    }
  }

  lifecycle {
    precondition {
      condition     = trimspace(var.data_source_id) != ""
      error_message = "var.data_source_id must be set when var.backup_id is set."
    }

    precondition {
      condition     = trimspace(var.restored_instance_machine_type) != ""
      error_message = "var.restored_instance_machine_type must be set when var.backup_id is set; the restore does not preserve the source instance's machine type."
    }

    precondition {
      condition     = trimspace(var.network) != "" && trimspace(var.subnetwork) != ""
      error_message = "var.network and var.subnetwork must be set when var.backup_id is set, otherwise the restored instance attaches to the default VPC network."
    }
  }
}

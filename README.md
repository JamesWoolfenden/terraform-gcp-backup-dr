# terraform-gcp-backup-dr

[![Build Status](https://github.com/JamesWoolfenden/terraform-gcp-backup-dr/workflows/Verify/badge.svg?branch=master)](https://github.com/JamesWoolfenden/terraform-gcp-backup-dr)
[![Latest Release](https://img.shields.io/github/release/JamesWoolfenden/terraform-gcp-backup-dr.svg)](https://github.com/JamesWoolfenden/terraform-gcp-backup-dr/releases/latest)
[![GitHub tag (latest SemVer)](https://img.shields.io/github/tag/JamesWoolfenden/terraform-gcp-backup-dr.svg?label=latest)](https://github.com/JamesWoolfenden/terraform-gcp-backup-dr/releases/latest)
![Terraform Version](https://img.shields.io/badge/tf-%3E%3D1.5.0-blue.svg)
[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)

Terraform module for a Backup and DR backup vault with a customer-managed
encryption key and an enforced minimum retention, plus an optional restore of a
backup into a new Compute Engine instance. Exercises holden's
`google_backup_dr_backup_vault` and `google_backup_dr_restore_workload`
policies.

## Usage

Add **module.backup_dr.tf** to your code:-

```terraform
module "backup_dr" {
  source          = "jameswoolfenden/backup-dr/gcp"
  version         = "0.0.1"
  backup_vault_id = "example-vault"
  location        = "europe-west2"
  kms_key_name    = google_kms_crypto_key.backupdr.id
}
```

`backup_minimum_enforced_retention_duration` is immutable in practice: backups
already in the vault cannot be deleted before it elapses, including by
deleting the vault. The module refuses anything under 7 days and defaults to
28. `access_restriction = "WITHIN_ORGANIZATION"` stops backups being shared
outside the organization.

Set `backup_id`, `data_source_id`, `network`, `subnetwork` and
`restored_instance_machine_type` to also restore a backup into a new instance;
leave `backup_id` empty and only the vault is created. The restore does not
preserve the source instance's machine type, so the target shape has to be
stated explicitly.

<!-- BEGINNING OF PRE-COMMIT-TERRAFORM DOCS HOOK -->
## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_google"></a> [google](#provider\_google) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [google_backup_dr_backup_vault.main](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/backup_dr_backup_vault) | resource |
| [google_backup_dr_restore_workload.main](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/backup_dr_restore_workload) | resource |
| [google_service_account.restored_instance](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/service_account) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_backup_id"></a> [backup\_id](#input\_backup\_id) | Backup restored into a new Compute Engine instance, empty to create the vault only | `string` | `""` | no |
| <a name="input_backup_vault_id"></a> [backup\_vault\_id](#input\_backup\_vault\_id) | Identifier of the backup vault | `string` | n/a | yes |
| <a name="input_data_source_id"></a> [data\_source\_id](#input\_data\_source\_id) | Data source the restore reads from, required when var.backup\_id is set | `string` | `""` | no |
| <a name="input_description"></a> [description](#input\_description) | Description of the backup vault | `string` | `"Managed by Terraform"` | no |
| <a name="input_kms_key_name"></a> [kms\_key\_name](#input\_kms\_key\_name) | Resource name of the Cloud KMS key used to encrypt backups and restored disks (CMEK) | `string` | n/a | yes |
| <a name="input_labels"></a> [labels](#input\_labels) | Labels applied to the backup vault | `map(string)` | `{}` | no |
| <a name="input_location"></a> [location](#input\_location) | Region of the backup vault | `string` | `"europe-west2"` | no |
| <a name="input_minimum_enforced_retention_duration"></a> [minimum\_enforced\_retention\_duration](#input\_minimum\_enforced\_retention\_duration) | Minimum period a backup cannot be deleted for, in seconds with an s suffix | `string` | `"2419200s"` | no |
| <a name="input_network"></a> [network](#input\_network) | Self-link of the network the restored instance attaches to | `string` | `""` | no |
| <a name="input_restored_instance_block_project_ssh_access"></a> [restored\_instance\_block\_project\_ssh\_access](#input\_restored\_instance\_block\_project\_ssh\_access) | Set the block-project-ssh-keys metadata item on the restored instance | `bool` | `true` | no |
| <a name="input_restored_instance_confidential_compute"></a> [restored\_instance\_confidential\_compute](#input\_restored\_instance\_confidential\_compute) | Enable Confidential Compute on the restored instance; requires a machine type that supports it (e.g. N2D, C2D) | `bool` | `false` | no |
| <a name="input_restored_instance_deletion_protection"></a> [restored\_instance\_deletion\_protection](#input\_restored\_instance\_deletion\_protection) | Protect the restored Compute Engine instance from deletion | `bool` | `true` | no |
| <a name="input_restored_instance_enable_oslogin"></a> [restored\_instance\_enable\_oslogin](#input\_restored\_instance\_enable\_oslogin) | Set the enable-oslogin metadata key on the restored instance | `bool` | `true` | no |
| <a name="input_restored_instance_machine_type"></a> [restored\_instance\_machine\_type](#input\_restored\_instance\_machine\_type) | Machine type of the restored Compute Engine instance, required when var.backup\_id is set | `string` | `""` | no |
| <a name="input_restored_instance_name"></a> [restored\_instance\_name](#input\_restored\_instance\_name) | Name of the restored Compute Engine instance | `string` | `"restored-instance"` | no |
| <a name="input_restored_instance_service_account_email"></a> [restored\_instance\_service\_account\_email](#input\_restored\_instance\_service\_account\_email) | Existing service account email to attach to the restored instance; leave empty to have the module create a dedicated service account with no IAM roles granted | `string` | `""` | no |
| <a name="input_restored_instance_shielded_config"></a> [restored\_instance\_shielded\_config](#input\_restored\_instance\_shielded\_config) | Shielded VM options for the restored Compute Engine instance; disable a field only if the source image was never built/signed for it | <pre>object({<br/>    enable_secure_boot          = bool<br/>    enable_vtpm                 = bool<br/>    enable_integrity_monitoring = bool<br/>  })</pre> | <pre>{<br/>  "enable_integrity_monitoring": true,<br/>  "enable_secure_boot": true,<br/>  "enable_vtpm": true<br/>}</pre> | no |
| <a name="input_subnetwork"></a> [subnetwork](#input\_subnetwork) | Self-link of the subnetwork the restored instance attaches to | `string` | `""` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_backup_vault_id"></a> [backup\_vault\_id](#output\_backup\_vault\_id) | ID of the backup vault |
| <a name="output_backup_vault_name"></a> [backup\_vault\_name](#output\_backup\_vault\_name) | Resource name of the backup vault |
| <a name="output_restore_workload_id"></a> [restore\_workload\_id](#output\_restore\_workload\_id) | ID of the restore workload, null when var.backup\_id is unset |
| <a name="output_service_account"></a> [service\_account](#output\_service\_account) | Service account the backup vault uses to access the CMEK key |
<!-- END OF PRE-COMMIT-TERRAFORM DOCS HOOK -->

## Help

**Got a question?**

File a GitHub [issue](https://github.com/JamesWoolfenden/terraform-gcp-backup-dr/issues).

## Copyrights

Copyright © 2019-2026 [Jim Woolfenden](https://github.com/JamesWoolfenden)

## License

See [LICENSE](LICENSE) for full details.


<!-- BEGINNING OF PRE-COMMIT-PIKE DOCS HOOK -->
The Terraform resource required is:

```golang
# apply role
resource "google_project_iam_custom_role" "terraform_pike" {
  project     = "pike-477416"
  role_id     = "terraform_pike"
  title       = "terraform_pike"
  description = "A user with least privileges"
  permissions = [
    "backupdr.backupVaults.create",
    "backupdr.backupVaults.delete",
    "backupdr.backupVaults.get",
    "backupdr.backupVaults.update",
    "backupdr.bvbackups.restore",
    "iam.serviceAccounts.create",
    "iam.serviceAccounts.delete",
    "iam.serviceAccounts.get",
    "iam.serviceAccounts.update"
  ]
}

# plan role
resource "google_project_iam_custom_role" "terraform_pike_plan" {
  project     = "pike-477416"
  role_id     = "terraform_pike_plan"
  title       = "terraform_pike_plan"
  description = "A user with least privileges"
  permissions = [
    "backupdr.backupVaults.get",
    "iam.serviceAccounts.get"
  ]
}


```
<!-- END OF PRE-COMMIT-PIKE DOCS HOOK -->

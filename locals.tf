locals {
  restored_instance_service_account_email = var.restored_instance_service_account_email != "" ? var.restored_instance_service_account_email : try(google_service_account.restored_instance[0].email, "")
}

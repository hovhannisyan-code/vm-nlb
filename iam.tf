resource "yandex_iam_service_account" "ig_sa" {
  name        = var.ig_service_account_name
  description = "Service account for instance group"
}

locals {
  ig_sa_roles = length(var.ig_service_account_roles) > 0 ? var.ig_service_account_roles : [var.ig_service_account_role]
}

resource "yandex_resourcemanager_folder_iam_member" "ig_sa_roles" {
  for_each = toset(local.ig_sa_roles)
  folder_id = var.folder_id
  role      = each.value
  member    = "serviceAccount:${yandex_iam_service_account.ig_sa.id}"
}

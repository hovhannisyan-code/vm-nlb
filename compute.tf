
data "yandex_compute_image" "ubuntu" {
  family = var.ubuntu_image_family
}

resource "yandex_compute_instance_group" "group1" {
  name               = var.ig_name
  folder_id          = var.folder_id
  service_account_id = yandex_iam_service_account.ig_sa.id
  depends_on         = [yandex_resourcemanager_folder_iam_member.ig_sa_roles]
  instance_template {
    platform_id = var.ig_platform_id
    resources {
      memory        = var.ig_resources.memory
      cores         = var.ig_resources.cores
      core_fraction = var.ig_resources.core_fraction
    }
    boot_disk {
      mode = "READ_WRITE"
      initialize_params {
        image_id = data.yandex_compute_image.ubuntu.id
        size     = var.ig_boot_disk_size_gb
      }
    }
    network_interface {
      network_id         = yandex_vpc_network.my_network.id
      subnet_ids         = [yandex_vpc_subnet.public.id]
      nat                = true
      security_group_ids = [yandex_vpc_security_group.main.id]
    }
    labels = var.ig_labels
    metadata = {
      user-data = templatefile("${path.module}/cloud-config.tftpl", {
        image_url = local.image_url
      })
    }
    network_settings {
      type = var.ig_network_type
    }
  }

  variables = var.ig_template_variables

  load_balancer {
    target_group_name = var.ig_nlb_target_group_name
  }

  scale_policy {
    fixed_scale {
      size = var.ig_fixed_size
    }
  }

  allocation_policy {
    zones = [var.default_zone]
  }

  deploy_policy {
    max_unavailable = var.ig_deploy_policy.max_unavailable
    max_creating    = var.ig_deploy_policy.max_creating
    max_expansion   = var.ig_deploy_policy.max_expansion
    max_deleting    = var.ig_deploy_policy.max_deleting
  }
}

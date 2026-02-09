
variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Folder ID"
  type        = string
}

variable "service_account_key_file" {
  description = "Path to the Yandex Service Account key file"
  type        = string
}

variable "default_zone" {
  description = "Default Yandex Cloud zone"
  type        = string
}

variable "vpc_name" {
  description = "VPC network name"
  type        = string
}

variable "public_subnet_name" {
  description = "Public subnet name"
  type        = string
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
}

variable "security_group_name" {
  description = "Security group name"
  type        = string
}

variable "security_group_ingress_cidr" {
  description = "Allowed ingress CIDR for security group"
  type        = string
}

variable "ubuntu_image_family" {
  description = "Image family for Ubuntu"
  type        = string
  default     = "ubuntu-2204-lts"
}

variable "ig_service_account_name" {
  description = "Service account name for instance group"
  type        = string
}

variable "ig_service_account_role" {
  description = "Folder IAM role for instance group service account"
  type        = string
  default     = "editor"
}

variable "ig_service_account_roles" {
  description = "Folder IAM roles for instance group service account (optional override)"
  type        = list(string)
  default     = []
}

variable "ig_name" {
  description = "Instance group name"
  type        = string
  default     = "test-ig"
}

variable "ig_platform_id" {
  description = "Platform ID for instance group"
  type        = string
  default     = "standard-v1"
}

variable "ig_resources" {
  description = "Resources for instance template"
  type = object({
    cores         = number
    memory        = number
    core_fraction = number
  })
  default = {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }
}

variable "ig_boot_disk_size_gb" {
  description = "Boot disk size in GB"
  type        = number
  default     = 8
}

variable "ig_labels" {
  description = "Labels for instances"
  type        = map(string)
  default = {
    label1 = "label1-value"
    label2 = "label2-value"
  }
}

variable "ig_network_type" {
  description = "Network settings type"
  type        = string
  default     = "STANDARD"
}

variable "ig_template_variables" {
  description = "Instance group template variables"
  type        = map(string)
  default     = {}
}

variable "ig_fixed_size" {
  description = "Fixed size for instance group"
  type        = number
  default     = 3
}

variable "ig_deploy_policy" {
  description = "Deploy policy for instance group"
  type = object({
    max_unavailable = number
    max_creating    = number
    max_expansion   = number
    max_deleting    = number
  })
  default = {
    max_unavailable = 2
    max_creating    = 2
    max_expansion   = 2
    max_deleting    = 2
  }
}

variable "ig_nlb_target_group_name" {
  description = "Target group name for network load balancer"
  type        = string
  default     = "ig-target-group"
}

variable "nlb_name" {
  description = "Network load balancer name"
  type        = string
  default     = "network-load-balancer-1"
}

variable "nlb_listener_name" {
  description = "Network load balancer listener name"
  type        = string
  default     = "network-load-balancer-1-listener"
}

variable "nlb_listener_port" {
  description = "Network load balancer listener port"
  type        = number
  default     = 80
}

variable "nlb_healthcheck_port" {
  description = "Network load balancer healthcheck port"
  type        = number
  default     = 80
}

variable "nlb_healthcheck_path" {
  description = "Network load balancer healthcheck path"
  type        = string
  default     = "/index.html"
}

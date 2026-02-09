resource "yandex_vpc_security_group" "main" {
  name       = var.security_group_name
  network_id = yandex_vpc_network.my_network.id

  ingress {
    protocol       = "TCP"
    description    = "SSH"
    v4_cidr_blocks = [var.security_group_ingress_cidr]
    port           = 22
  }

  ingress {
    protocol       = "ICMP"
    description    = "ICMP"
    v4_cidr_blocks = [var.security_group_ingress_cidr]
  }

  ingress {
    protocol       = "TCP"
    description    = "HTTP"
    v4_cidr_blocks = [var.security_group_ingress_cidr]
    port           = 80
  }

  egress {
    protocol       = "ANY"
    description    = "All outbound"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

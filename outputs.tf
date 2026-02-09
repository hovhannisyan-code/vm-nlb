output "nlb_ip" {
  description = "Network Load Balancer external IPv4"
  value = one([
    for l in yandex_lb_network_load_balancer.nlb.listener :
    one([for e in l.external_address_spec : e.address])
  ])
}

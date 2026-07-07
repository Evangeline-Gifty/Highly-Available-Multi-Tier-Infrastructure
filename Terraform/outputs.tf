output "app1_public_ip" {
  value = aws_instance.app_server_1.public_ip
}

output "app2_public_ip" {
  value = aws_instance.app_server_2.public_ip
}

output "db_public_ip" {
  value = aws_instance.db_server.public_ip
}

output "load_balancer_dns" {
  value = aws_lb.alb_1.dns_name
}
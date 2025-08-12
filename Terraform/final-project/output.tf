output "frontend_lb_public_ip" {
  description = "Public IP of the frontend load balancer"
  value       = module.frontend_lb.public_ip_address
}
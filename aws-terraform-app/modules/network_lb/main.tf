resource "aws_lb" "network_lb" {
  name               = var.network_lb_name
  internal           = false
  load_balancer_type = "network"
  security_groups    = var.security_groups
  subnets            = var.subnets

  enable_deletion_protection = var.enable_deletion_protection
  tags = var.tags
}

resource "aws_lb_listener" "network_lb_listener" {
  load_balancer_arn = aws_lb.network_lb.arn
  port              = var.listener_port
  protocol          = var.listener_protocol

  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.network_lb_target_group.arn
  }
}

resource "aws_lb_target_group" "network_lb_target_group" {
  name     = var.target_group_name
  port     = var.target_group_port
  protocol = var.target_group_protocol
  vpc_id   = var.vpc_id

  health_check {
    healthy_threshold   = var.health_check_healthy_threshold
    unhealthy_threshold = var.health_check_unhealthy_threshold
    timeout             = var.health_check_timeout
    interval            = var.health_check_interval
    path                = var.health_check_path
    protocol            = var.health_check_protocol
  }
}

resource "aws_lb_target_group_attachment" "network_lb_attachment" {
  target_group_arn = aws_lb_target_group.network_lb_target_group.arn
  target_id        = var.target_id
  port             = var.target_group_port
}

output "network_lb_arn" {
  value = aws_lb.network_lb.arn
}

output "network_lb_dns_name" {
  value = aws_lb.network_lb.dns_name
}
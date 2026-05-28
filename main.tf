resource "aws_lb" "main" {
  name               = "alb-prueba2"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [var.sg_alb_id]
  subnets            = var.public_subnets

  enable_deletion_protection = false

  tags = { Name = "alb-prueba2", Environment = "dev" }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = var.target_group_arn
  }
}
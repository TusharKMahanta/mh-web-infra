##############################################################
# Network Load Balancer
##############################################################
resource "aws_lb" "nlb" {
  name               = "ecs-nlb"
  internal           = false
  load_balancer_type = "network"
  subnets            = [var.resource.subnet_id]

  enable_deletion_protection = false
  idle_timeout               = 60

  tags = {
    Name = var.resource.tag
  }
}

##############################################################
# Target Group
##############################################################
resource "aws_lb_target_group" "ecs_tg" {
  name        = "ecs-tg"
  port        = 8080
  protocol    = "TCP"
  target_type = "ip"          # for Fargate or awsvpc mode
  vpc_id      = var.resource.vpc_id

  health_check {
    protocol            = "TCP"
    healthy_threshold   = 3
    unhealthy_threshold = 3
    interval            = 30
  }

  tags = {
    Name = var.resource.tag
  }
}

##############################################################
# NLB Listener
##############################################################
resource "aws_lb_listener" "nlb_listener" {
  load_balancer_arn = aws_lb.nlb.arn
  port              = 8080
  protocol          = "TCP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.ecs_tg.arn
  }
}
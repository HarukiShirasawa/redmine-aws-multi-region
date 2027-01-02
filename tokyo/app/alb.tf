resource "aws_lb_target_group" "redmine" {
  name        = "redmine-tokyo-tg"
  target_type = "ip"
  protocol    = "HTTP"
  port        = 3000
  vpc_id      = data.aws_ssm_parameter.vpc_id.insecure_value

  health_check {
    path                = "/login"
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 5
  }
}

resource "aws_lb" "main" {
  name               = "redmine-tokyo-alb"
  load_balancer_type = "application"
  internal           = false
  security_groups    = [data.aws_ssm_parameter.alb_sg_id.insecure_value]

  subnets = [
    data.aws_ssm_parameter.public_subnet_1a_id.insecure_value,
    data.aws_ssm_parameter.public_subnet_1c_id.insecure_value,
  ]
}

resource "aws_lb_listener" "https" {
  load_balancer_arn = aws_lb.main.arn
  protocol          = "HTTPS"
  port              = 443
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-Res-PQ-2025-09"
  certificate_arn   = data.aws_ssm_parameter.certificate_arn.insecure_value

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.redmine.arn

    forward {
      target_group {
        arn = aws_lb_target_group.redmine.arn
      }
      stickiness {
        enabled  = false
        duration = 3600
      }
    }
  }
}
resource "aws_security_group" "alb" {
  name        = "redmine-tokyo-alb-sg"
  description = "Allow HTTPS to ALB"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "redmine-tokyo-alb-sg"
  }
}

resource "aws_security_group" "efs" {
  name        = "redmine-tokyo-efs-sg"
  description = "Allow NFS from ECS"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "redmine-tokyo-efs-sg"
  }
}

resource "aws_security_group" "rds" {
  name        = "redmine-tokyo-rds-sg"
  description = "Allow MySQL from ECS"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "redmine-tokyo-rds-sg"
  }
}

resource "aws_security_group" "vpce" {
  name        = "redmine-tokyo-vpce-sg"
  description = "Allow HTTPS from ECS"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "redmine-tokyo-vpce-sg"
  }
}

resource "aws_security_group" "ecs" {
  name        = "redmine-tokyo-ecs-sg"
  description = "Allow Redmine from ALB"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "redmine-tokyo-ecs-sg"
  }
}

resource "aws_vpc_security_group_ingress_rule" "vpce_from_ecs" {
  security_group_id            = aws_security_group.vpce.id
  referenced_security_group_id = aws_security_group.ecs.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
  description                  = "From ECS"
}

resource "aws_vpc_security_group_ingress_rule" "efs_from_ecs" {
  security_group_id            = aws_security_group.efs.id
  referenced_security_group_id = aws_security_group.ecs.id
  ip_protocol                  = "tcp"
  from_port                    = 2049
  to_port                      = 2049
  description                  = "From ECS"
}

resource "aws_vpc_security_group_ingress_rule" "rds_from_ecs" {
  security_group_id            = aws_security_group.rds.id
  referenced_security_group_id = aws_security_group.ecs.id
  ip_protocol                  = "tcp"
  from_port                    = 3306
  to_port                      = 3306
  description                  = "From ECS"
}

resource "aws_vpc_security_group_ingress_rule" "ecs_from_alb" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.alb.id
  ip_protocol                  = "tcp"
  from_port                    = 3000
  to_port                      = 3000
  description                  = "From ALB"
}

resource "aws_vpc_security_group_ingress_rule" "alb_from_my_ip" {
  security_group_id            = aws_security_group.alb.id
  cidr_ipv4                    = var.my_ip_cidr
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
  description                  = "My home IP"
}

resource "aws_vpc_security_group_egress_rule" "alb_to_ecs" {
  security_group_id            = aws_security_group.alb.id
  referenced_security_group_id = aws_security_group.ecs.id
  ip_protocol                  = "tcp"
  from_port                    = 3000
  to_port                      = 3000
  description                  = "To ECS"
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_s3" {
  security_group_id = aws_security_group.ecs.id
  prefix_list_id    = aws_vpc_endpoint.s3.prefix_list_id
  ip_protocol       = "tcp"
  from_port         = 443
  to_port           = 443
  description       = "To S3"
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_rds" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.rds.id
  ip_protocol                  = "tcp"
  from_port                    = 3306
  to_port                      = 3306
  description                  = "To RDS"
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_efs" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.efs.id
  ip_protocol                  = "tcp"
  from_port                    = 2049
  to_port                      = 2049
  description                  = "To EFS"
}

resource "aws_vpc_security_group_egress_rule" "ecs_to_vpce" {
  security_group_id            = aws_security_group.ecs.id
  referenced_security_group_id = aws_security_group.vpce.id
  ip_protocol                  = "tcp"
  from_port                    = 443
  to_port                      = 443
  description                  = "To VPCE"
}
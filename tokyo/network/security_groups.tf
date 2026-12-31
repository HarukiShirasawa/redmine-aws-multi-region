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
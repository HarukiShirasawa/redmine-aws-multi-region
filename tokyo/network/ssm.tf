resource "aws_ssm_parameter" "data_subnet_1a_id" {
  name  = "/redmine/tokyo/network/data-subnet-1a-id"
  type  = "String"
  value = aws_subnet.data_1a.id
}

resource "aws_ssm_parameter" "data_subnet_1c_id" {
  name  = "/redmine/tokyo/network/data-subnet-1c-id"
  type  = "String"
  value = aws_subnet.data_1c.id
}

resource "aws_ssm_parameter" "rds_sg_id" {
  name  = "/redmine/tokyo/network/rds-sg-id"
  type  = "String"
  value = aws_security_group.rds.id
}

resource "aws_ssm_parameter" "efs_sg_id" {
  name  = "/redmine/tokyo/network/efs-sg-id"
  type  = "String"
  value = aws_security_group.efs.id
}

resource "aws_ssm_parameter" "vpc_id" {
  name  = "/redmine/tokyo/network/vpc-id"
  type  = "String"
  value = aws_vpc.main.id
}

resource "aws_ssm_parameter" "public_subnet_1a_id" {
  name  = "/redmine/tokyo/network/public-subnet-1a-id"
  type  = "String"
  value = aws_subnet.public_1a.id
}

resource "aws_ssm_parameter" "public_subnet_1c_id" {
  name  = "/redmine/tokyo/network/public-subnet-1c-id"
  type  = "String"
  value = aws_subnet.public_1c.id
}

resource "aws_ssm_parameter" "alb_sg_id" {
  name  = "/redmine/tokyo/network/alb-sg-id"
  type  = "String"
  value = aws_security_group.alb.id
}
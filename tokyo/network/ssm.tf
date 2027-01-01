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
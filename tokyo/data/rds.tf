resource "aws_db_subnet_group" "main" {
  name        = "redmine-tokyo-db-subnet-group"
  description = "Private data subnets for Redmine RDS"

  subnet_ids = [
    data.aws_ssm_parameter.data_subnet_1a_id.insecure_value,
    data.aws_ssm_parameter.data_subnet_1c_id.insecure_value,
  ]
}

resource "aws_db_parameter_group" "main" {
  name        = "redmine-tokyo-mysql84"
  family      = "mysql8.4"
  description = "Redmine MySQL 8.4 parameters"

  # Redmine公式の案内に合わせる
  parameter {
    name  = "transaction_isolation"
    value = "READ-COMMITTED"
  }
}

resource "aws_db_instance" "main" {
  identifier               = "redmine-tokyo-db"
  engine                   = "mysql"
  engine_version           = "8.4.13"
  engine_lifecycle_support = "open-source-rds-extended-support-disabled"
  instance_class           = "db.t4g.micro"
  multi_az                 = true # AZ障害に備える

  db_name             = "redmine"
  username            = "admin"
  password_wo         = ephemeral.random_password.db_admin.result
  password_wo_version = local.db_password_version

  storage_type          = "gp3"
  allocated_storage     = 20
  max_allocated_storage = 100 # 料金の上限を決める
  storage_encrypted     = true

  db_subnet_group_name   = aws_db_subnet_group.main.name
  parameter_group_name   = aws_db_parameter_group.main.name
  vpc_security_group_ids = [data.aws_ssm_parameter.rds_sg_id.insecure_value]

  backup_retention_period = 7
  backup_window           = "18:00-18:30"         # JST 3:00
  maintenance_window      = "sat:19:00-sat:19:30" # JST 日曜4:00
  copy_tags_to_snapshot   = true

  auto_minor_version_upgrade      = false
  enabled_cloudwatch_logs_exports = ["error"]

  # 毎日destroyするため。実際の本番では逆にする
  deletion_protection = false
  skip_final_snapshot = true
}
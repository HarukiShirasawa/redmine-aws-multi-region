resource "aws_secretsmanager_secret" "db_admin" {
  name        = "redmine-tokyo-db-admin"
  description = "Admin credentials for Redmine MySQL"

  # 学習用に毎日destroyするため。実際の本番では7〜30日にする
  recovery_window_in_days = 0
}

locals {
  # 変えるときは数字を1つ増やす。RDSとシークレットが一緒に変わる
  db_password_version = 1
}

ephemeral "random_password" "db_admin" {
  length  = 32
  special = false
}

resource "aws_secretsmanager_secret_version" "db_admin" {
  secret_id = aws_secretsmanager_secret.db_admin.id

  secret_string_wo = jsonencode({
    engine   = "mysql"
    host     = aws_db_instance.main.address
    port     = aws_db_instance.main.port
    dbname   = aws_db_instance.main.db_name
    username = aws_db_instance.main.username
    password = ephemeral.random_password.db_admin.result
  })
  secret_string_wo_version = local.db_password_version
}
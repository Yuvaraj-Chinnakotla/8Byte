resource "aws_db_subnet_group" "db" {
  name       = "db-subnet-group"
  subnet_ids = var.private_subnets
}

resource "aws_security_group" "rds" {
  vpc_id = var.vpc_id

  ingress {
    from_port = 5432
    to_port   = 5432
    protocol  = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}

resource "aws_db_instance" "postgres" {
  identifier = "postgres-db"

  engine         = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20

  username = "admin"
  password = "Password123!"

  db_subnet_group_name   = aws_db_subnet_group.db.name
  vpc_security_group_ids = [aws_security_group.rds.id]

  skip_final_snapshot = true
}
terraform {
  backend "s3" {
    bucket         = "yuvaraj-terraform-state-2026"
    key            = "dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-lock-table"
  }
}
terraform {
  backend "s3" {
    bucket         = "REPLACE_ME_terraform_state_bucket"
    key            = "myapp/prod/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "REPLACE_ME_terraform_lock_table"
    encrypt        = true
  }
}

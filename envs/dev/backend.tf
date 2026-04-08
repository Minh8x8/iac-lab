terraform {

  backend "s3" {

    bucket = "tri-terraform-state-12345"

    key = "dev/terraform.tfstate"

    region = "ap-southeast-1"

    dynamodb_table = "terraform-lock"

    encrypt = true
  }
}

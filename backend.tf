terraform {
  backend "s3" {
    bucket = "607601850562-action"
    key = "terraform/state/terraform.tfstate"
    region = "ap-northeast-2"
  }
}




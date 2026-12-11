terraform {
  backend "s3" {
    bucket         = "shopops-tfstate-691842138835"
    key            = "shopops/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "shopops-tflock"
    encrypt        = true
  }
}

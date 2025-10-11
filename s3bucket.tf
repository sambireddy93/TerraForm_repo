main.tf
resource "aws_s3_bucket" "mys3" {
  bucket = var.bkt_name
  tags = {
    Name        = var.bkt_name
  }
}

variables.tf
variable "bkt_name" {}

outputs.tfvars
bkt_name = "mys3-bkt"

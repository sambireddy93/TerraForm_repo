resource "aws_s3_bucket" "mys3" {
  bucket = var.bkt_name
  tags = {
    Name        = var.bkt_name
  }
}

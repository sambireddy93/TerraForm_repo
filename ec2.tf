/* main.tf */
resource "aws_instance" "myec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name = var.ec2_key_name
  subnet_id = var.ec2_sub_id
  tags = {
    Name = var.ec2_name
  }
}


/* ec2 variables */

variable "ami_id" {}
variable "instance_type" {}
variable "ec2_key_name" {}
variable "ec2_name" {}
variable "ec2_sub_id" {}

/* output.tfvars */
ami_id="ami-01102c5e8ab69fb75"
instance_type="t2.micro"
ec2_key_name="mykey"
ec2_sub_id = "xxxxxxx"

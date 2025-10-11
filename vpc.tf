/* main.tf */
resource "aws_vpc" "myvpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = var.vpc_name
  }
}

resource "aws_internet_gateway" "myigw" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = var.vpc_igw_name
  }
}


resource "aws_route_table" "myroute" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
  }

  tags = {
    Name = var.vpc_route_name
  }
}

resource "aws_subnet" "mysub" {
  vpc_id     = aws_vpc.myvpc.id
  cidr_block = var.vpc_sub_cidr

  tags = {
    Name = var.vpc_sub_name
  }
}

resource "aws_route_table_association" "route_assoc" {
  subnet_id      = aws_subnet.mysub.id
  route_table_id = aws_route_table.myroute.id
}

/* vpc varibles */

variable "vpc_cidr" {}
variable "vpc_name" {}
variable "vpc_igw_name" {}
variable "vpc_route_name" {}
variable "vpc_sub_cidr" {}
variable "vpc_sub_name" {}


/* output.tfvars   */

bkt_name="my-s3-bkt"   /* assigning to s3 bucket */
vpc_cidr="10.150.0.0/16"
vpc_name="my-vpc"
vpc_igw_name="my-vpc-igw"
vpc_route_name="my-vpc-route"
vpc_sub_name="my-vpc-sub1"
vpc_sub_cidr="10.150.10.0/24"

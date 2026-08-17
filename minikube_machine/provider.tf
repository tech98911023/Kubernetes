terraform {
 required_providers {
   aws = {
     source = "hashicorp/aws"
     version = "~> 6.0"
   }
 }
}
module "ec2-instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "6.4.0"
}
provider "aws" {
 region = "ap-south-1"
}
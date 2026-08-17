variable "My_instance_name"{
    default = "kind_ec2_instance"
    type = string
}

variable "aws_storage_set" {
    default = "30"
    type = string
}

variable "aws_instance_type" {
    default = "t3.small"
    type = string
}

variable "My_ami_id" {
    default = "ami-01a00762f46d584a1"  # Example AMI ID, replace with a valid one for your region
    type = string
}
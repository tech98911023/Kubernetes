output "Instance_dns_name" {
  description = "The public DNS name assigned to the EC2 instance"
  value       = module.ec2_instance.public_dns
}

output "Instance_public_ip" {
  description = "The public IP address of the EC2 instance"
  value       = module.ec2_instance.public_ip
}

output "Instance_id" {
  description = "The ID of the EC2 instance"
  value       = module.ec2_instance.id
}
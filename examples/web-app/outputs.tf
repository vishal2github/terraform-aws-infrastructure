output "instance_id" {
  description = "ID of the EC2 web server instance"
  value       = module.ec2.instance_id
}

output "public_ip" {
  description = "Public IP address of the EC2 web server"
  value       = module.ec2.public_ip
}

output "security_group_id" {
  description = "ID of the EC2 web server security group"
  value       = module.ec2.security_group_id
}

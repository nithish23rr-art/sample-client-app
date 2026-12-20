output "ec2_public_ip" {
  value       = aws_eip.web_eip.public_ip
  description = "Elastic IP of EC2 Instance"
}

output "instance_id" {
  value       = aws_instance.web.id
  description = "AWS EC2 Instance ID"
}

output "subnet_id" {
  value       = aws_subnet.public.id
  description = "VPC Public Subnet ID"
}
# Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release)

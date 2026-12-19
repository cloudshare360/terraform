output "instance_id" {
  description = "ID of the EC2 instance created by module"
  value       = aws_instance.example.id
}

output "private_ip" {
  description = "Private IP of the EC2 instance"
  value       = aws_instance.example.private_ip
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.prometheus[*].id
}

output "instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.prometheus[*].public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the EC2 instance"
  value       = aws_instance.prometheus[*].public_dns
}

output "instance_state" {
  description = "State of the EC2 instance"
  value       = aws_instance.prometheus[*].instance_state
}

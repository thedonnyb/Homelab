# Show the server's IP 
output "public_ip" {
  value = aws_instance.app_server.public_ip
}
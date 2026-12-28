# Show the server's IP 
output "public_ip" {
  value = aws_instance.gh_server.public_ip
}
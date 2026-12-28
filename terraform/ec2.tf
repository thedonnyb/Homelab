# Create an EC2 instance (VM) from the Rocky Linux AMI
resource "aws_instance" "gh_server" {
  ami                    = data.aws_ami.rocky.id
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]
  key_name               = aws_key_pair.ci.key_name

  tags = {
    Name = "gh_server"
  }
}
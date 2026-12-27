# Create an EC2 instance (VM) from the Rocky Linux AMI


resource "aws_instance" "gh_server" {
  ami           = data.aws_ami.rocky.id
  instance_type = "t2.micro"

  tags = {
    Name = "throwaway"
  }
}
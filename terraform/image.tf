# Look up the Rocky Linux 9.7 AMI and get its ID

data "aws_ami" "rocky" {
  most_recent = true

  filter {
    name   = "name"
    values = ["Rocky-9-EC2-Base-9.7-20251123.2.x86_64"]
  }

  owners = ["792107900819"] # Canonical
}

# search for and use selected image
# get id for registered image

data "aws_ami" "rocky" {
  most_recent = true

  filter {
    name   = "name"
    values = ["Rocky-9-EC2-Base-9.7-20251123.2.x86_64"]
  }

  owners = ["792107900819"] # Canonical
}
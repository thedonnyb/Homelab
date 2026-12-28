# Find this variable name and save the value

variable "ssh_public_key" {
  type = string
}

# Save the key to AWS console
resource "aws_key_pair" "ci" {
  key_name   = "ci_key"
  public_key = var.ssh_public_key
}

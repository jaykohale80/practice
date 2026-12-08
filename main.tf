# Create EC2 Instance
resource "aws_instance" "my_ec2" {
  ami           = ami-0389f259f4c545f2e
  instance_type = "c7i.flexlarge"

  tags = {
    Name = "Jenkins-Terraform-EC2"
  }
}

# Display Public IP
output "44.220.179.106" {
  value = aws_instance.my_ec2.public_ip
}

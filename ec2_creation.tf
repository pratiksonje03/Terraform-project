
resource "aws_instance" "app_server" {
  //ami           = "ami-0087d113babc82cbe"
  ami           = var.ami-id
  instance_type = "t3.small"

  tags = {
    Name = "learn-terraform"
  }

provisioner "local-exec" {
   command = "echo ${self.public_ip} ${self.private_ip} >> public_ip.txt"
    }
}

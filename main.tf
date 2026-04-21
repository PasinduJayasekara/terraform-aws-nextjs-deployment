data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

# Security Group
resource "aws_security_group" "web_sg" {
  name        = "web_sg"
  description = "Allow HTTP and SSH"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-sg"
  }
}

# EC2 Instance
resource "aws_instance" "web" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  user_data = <<-EOF
              #!/bin/bash

              exec > /var/log/user-data.log 2>&1

              export DEBIAN_FRONTEND=noninteractive

              apt update -y
              apt install -y git docker.io

              systemctl start docker
              systemctl enable docker

              usermod -aG docker ubuntu

              # Switch to ubuntu user
              su - ubuntu <<'EOL'

              cd ~

              # Clean previous repo if exists
              rm -rf React-Travel-app

              git clone https://github.com/PasinduJayasekara/React-Travel-app.git

              cd React-Travel-app

              # Clean previous containers/images (important)
              docker stop $(docker ps -aq) 2>/dev/null || true
              docker rm $(docker ps -aq) 2>/dev/null || true

              # Build image
              docker build -t nextjs-app .

              # Run container (port 80 → 3000)
              docker run -d -p 80:3000 --name nextjs-container nextjs-app

              EOL
              EOF

  tags = {
    Name = "Terraform-NextJS-Docker-Server"
  }
}
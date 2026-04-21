data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"] # Canonical (Ubuntu)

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

  ingress {
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-sg"
  }
}

# EC2 Instance
resource "aws_instance" "web" {
  ami = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  user_data = <<-EOF
              #!/bin/bash

              # Update system
              apt update -y

              # Install Git + curl
              apt install -y git curl

              # Install Node.js 18
              curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
              apt install -y nodejs

              # Install PM2
              npm install -g pm2

              # Switch to ubuntu user
              su - ubuntu <<'EOL'

              cd ~

              git clone https://github.com/PasinduJayasekara/React-Travel-app.git

              cd React-Travel-app

              npm install
              npm run build

              pm2 start "npm start -- -H 0.0.0.0" --name "next-app"
              pm2 save

              EOL
              EOF

  tags = {
    Name = "Terraform-NextJS-Server"
  }
}
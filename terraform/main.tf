resource "aws_vpc" "gabby_vpc" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = {
    Name = "gabby-web-vpc"
  }
}

resource "aws_subnet" "gabby_subnet" {
  vpc_id            = aws_vpc.gabby_vpc.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "eu-west-2a"
  tags = {
    Name = "gabby-web-subnet"
  }
}

resource "aws_security_group" "jenkins_sg" {
  name        = "gabby-jenkins-sg"
  description = "Restricted SSH and Jenkins access"
  vpc_id      = aws_vpc.gabby_vpc.id

  ingress {
    description = "SSH from your own /32 IP only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["203.0.113.10/32"]
  }

  egress {
    description = "Outbound HTTPS for updates and Docker Hub"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

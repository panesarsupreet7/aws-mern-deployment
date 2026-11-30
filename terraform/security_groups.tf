resource "aws_security_group" "web" {
  name        = "${var.project_name}-web-sg"
  description = "Security group for Web EC2"
  vpc_id     = aws_vpc.main.id

  ingress {
    description = "SSH from administrator IP"
    from_port   = 22
    to_port     = 22
    protocol     = "tcp"
    cidr_blocks = ["${var.my_ip}/32"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol     = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Temporary for the lab's direct backend access.
  # Prefer a reverse proxy and remove public port 3001 later.
  ingress {
    description = "Backend API"
    from_port   = 3001
    to_port     = 3001
    protocol     = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol     = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-web-sg"
  }
}

resource "aws_security_group" "db" {
  name        = "${var.project_name}-db-sg"
  description = "Security group for private DB EC2"
  vpc_id     = aws_vpc.main.id

  ingress {
    description     = "MongoDB from Web EC2"
    from_port      = 27017
    to_port        = 27017
    protocol        = "tcp"
    security_groups = [aws_security_group.web.id]
  }

  ingress {
    description     = "SSH from Web EC2 jump host"
    from_port      = 22
    to_port        = 22
    protocol        = "tcp"
    security_groups = [aws_security_group.web.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol     = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-db-sg"
  }
}
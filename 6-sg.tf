resource "aws_security_group" "tg-sg01" {
  name        = "tg-sg01"
  description = "Allow target group on port 80"
  vpc_id      = aws_vpc.office_hours_vpc_from_terraform.id

  tags = {
    Name = "tg-sg01"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_tg_ipv4" {
  security_group_id = aws_security_group.tg-sg01.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_from_tg_ipv4" {
  security_group_id = aws_security_group.tg-sg01.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}



resource "aws_security_group" "alb-01-sg01" {
  name        = "alb-01-sg01"
  description = "Web Load Balancer"
  vpc_id      = aws_vpc.office_hours_vpc_from_terraform.id

  tags = {
    Name = "lee-loves-lizzo-load-balancing"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_alb_01_ipv4" {
  security_group_id = aws_security_group.alb-01-sg01.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_from_alb__ipv4" {
  security_group_id = aws_security_group.alb-01-sg01.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
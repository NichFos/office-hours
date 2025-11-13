# Public Route Table


resource "aws_route_table" "public" {
  vpc_id = aws_vpc.office_hours_vpc_from_terraform.id
  tags   = { Name = "public" }
}

resource "aws_route" "public_default" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.office_hours_igw_from_terraform.id
}

resource "aws_route_table_association" "public-eu-west-1a" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public-eu-west-1a.id
}

resource "aws_route_table_association" "public-eu-west-1b" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public-eu-west-1b.id
}

resource "aws_route_table_association" "public-eu-west-1c" {
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.public-eu-west-1c.id
}


# Private Route Table


resource "aws_route_table" "private" {
  vpc_id = aws_vpc.office_hours_vpc_from_terraform.id
  tags   = { Name = "private" }
}

resource "aws_route" "private_default" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.office_hours_nat_gateway.id
}

resource "aws_route_table_association" "private-eu-west-1a" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.private-eu-west-1a.id
}

resource "aws_route_table_association" "private-eu-west-1b" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.private-eu-west-1b.id
}

resource "aws_route_table_association" "private-eu-west-1c" {
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.private-eu-west-1c.id
}
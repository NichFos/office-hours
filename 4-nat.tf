resource "aws_eip" "lizzos-yacht-eip" {
 domain = "vpc"

  tags = {
    Name = "lizzos-yacht-eip"
  }
}

resource "aws_nat_gateway" "office_hours_nat_gateway" {
  allocation_id = aws_eip.lizzos-yacht-eip.id
  subnet_id     = aws_subnet.public-eu-west-1a.id

  tags = {
    Name = "office-hours-nat-terraform"
  }

  depends_on = [aws_internet_gateway.office_hours_igw_from_terraform]
}
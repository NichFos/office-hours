resource "aws_internet_gateway" "office_hours_igw_from_terraform" {
  vpc_id = aws_vpc.office_hours_vpc_from_terraform.id

  tags = {
    Name    = "office-hours-igw-from-terraform"
    Service = "Public connect"
    Owner   = "Nick"
    Planet  = "ZDR"
  }
}
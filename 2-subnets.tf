#These are   for  public

resource "aws_subnet" "public-eu-west-1a" {
  vpc_id                  = aws_vpc.office_hours_vpc_from_terraform.id
  cidr_block              = "10.80.6.0/24"
  availability_zone       = "eu-west-1a"
  map_public_ip_on_launch = true

  tags = {
    Name    = "public-eu-west-1a"
    Service = "Subnetwork"
    Owner   = "Nick"
    Planet  = "ZDR"
  }
}

resource "aws_subnet" "public-eu-west-1b" {
  vpc_id                  = aws_vpc.office_hours_vpc_from_terraform.id
  cidr_block              = "10.80.7.0/24"
  availability_zone       = "eu-west-1b"
  map_public_ip_on_launch = true

  tags = {
    Name    = "public-eu-west-1b"
    Service = "Subnetwork"
    Owner   = "Nick"
    Planet  = "ZDR"
  }
}


resource "aws_subnet" "public-eu-west-1c" {
  vpc_id                  = aws_vpc.office_hours_vpc_from_terraform.id
  cidr_block              = "10.80.8.0/24"
  availability_zone       = "eu-west-1c"
  map_public_ip_on_launch = true

  tags = {
    Name    = "public-eu-west-1c"
    Service = "Subnetwork"
    Owner   = "Nick"
    Planet  = "ZDR"
  }
}

#these are for private
resource "aws_subnet" "private-eu-west-1a" {
  vpc_id            = aws_vpc.office_hours_vpc_from_terraform.id
  cidr_block        = "10.80.26.0/24"
  availability_zone = "eu-west-1a"

  tags = {
    Name    = "private-eu-west-1a"
    Service = "Subnetwork"
    Owner   = "Nick"
    Planet  = "ZDR"
  }
}

resource "aws_subnet" "private-eu-west-1b" {
  vpc_id            = aws_vpc.office_hours_vpc_from_terraform.id
  cidr_block        = "10.80.27.0/24"
  availability_zone = "eu-west-1b"

  tags = {
    Name    = "private-eu-west-1b"
    Service = "Subnetwork"
    Owner   = "Nick"
    Planet  = "ZDR"
  }
}


resource "aws_subnet" "private-eu-west-1c" {
  vpc_id            = aws_vpc.office_hours_vpc_from_terraform.id
  cidr_block        = "10.80.28.0/24"
  availability_zone = "eu-west-1c"

  tags = {
    Name    = "private-eu-west-1c"
    Service = "Subnetwork"
    Owner   = "Nick"
    Planet  = "ZDR"
  }
}
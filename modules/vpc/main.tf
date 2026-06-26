# VPC

resource "aws_vpc" "my-vpc" {
  cidr_block       = var.vpc_cidr
  instance_tenancy = "default"

  tags = {
    Name = "practice-vpc"
  }
}

# 2 Subnets

resource "aws_subnet" "subnets" {
  count = length(var.subnet.cidr)
  vpc_id = aws_vpc.my-vpc.id
  cidr_block = var.subnet.cidr[count.index]
  availability_zone = data.aws_availability_zones.available.names.[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "var.subnet_names[count.index]"
  }
}

# Internet Gateway

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.my-vpc

  tags = {
    Name = "practice-igw"
  }
}

# Route table

resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.my-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "practice-rt"
  }
}

#Route Table Association

resource "aws_route_table_association" "rta" {
    count = length(var.subnet_cidr)
  subnet_id      = aws_subnet.subnets[count.index]
  route_table_id = aws_route_table.rt.id

}







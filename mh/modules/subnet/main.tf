# 1. Create Subnet
resource "aws_subnet" "mh-private-subnet-rs" {
  vpc_id     = var.resource.vpc_id
  cidr_block = var.resource.cidr_block
  tags = {
    Name = "${var.resource.tag}-private-subnet"
  }
}
# 1. Create Public Subnet
resource "aws_subnet" "mh-public-subnet-rs" {
  vpc_id     = var.resource.vpc_id
  cidr_block = "10.0.1.0/24"
  availability_zone = aws_subnet.mh-private-subnet-rs.availability_zone
  map_public_ip_on_launch = true
  tags = {
    Name = "${var.resource.tag}-public-subnet"
  }
}

# 2. Internet Gateway
resource "aws_internet_gateway" "mh-internet-gateway-rs" {
  vpc_id = var.resource.vpc_id
  tags = {
    Name = "${var.resource.tag}-internet-gateway"
  }
} 


# 3. Route Table public
resource "aws_route_table" "mh-public-internet-route-table-rs" {
  vpc_id = var.resource.vpc_id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.mh-internet-gateway-rs.id
  }
  tags = {
    Name = "${var.resource.tag}-route-table"
  }
}

# 3. Route Table public
resource "aws_route_table" "mh-private-internet-route-table-rs" {
  vpc_id = var.resource.vpc_id
  route {
    cidr_block = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.mh-aws-nat-gateway-rs.id
  }
  tags = {
    Name = "${var.resource.tag}-route-table"
  }
}
# 4. Associate Route Table with Subnet Public
resource "aws_route_table_association" "mh-public-route-table-association" {
  subnet_id      = aws_subnet.mh-public-subnet-rs.id
  route_table_id = aws_route_table.mh-public-internet-route-table-rs.id
}
# 4. Associate Route Table with Subnet private 
resource "aws_route_table_association" "mh-private-route-table-association" {
  subnet_id      = aws_subnet.mh-private-subnet-rs.id
  route_table_id = aws_route_table.mh-private-internet-route-table-rs.id
}

# Elastic IP for NAT Gateway
resource "aws_eip" "mh-nat-rs" {
  domain = "vpc"
}

# NAT Gateway in a public subnet
resource "aws_nat_gateway" "mh-aws-nat-gateway-rs" {
  allocation_id = aws_eip.mh-nat-rs.id
  subnet_id     = aws_subnet.mh-public-subnet-rs.id

  tags = {
    Name = "${var.resource.tag}-nat-gateway"
  }
}
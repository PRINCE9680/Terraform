# Create aws vpc

resource "aws_vpc" "main" {
  cidr_block       = var.cidr_block_vpc
  instance_tenancy = var.instance_tenancy

  tags = {
    Name = var.Name_vpc
  }
}

# create aws public subnet

resource "aws_subnet" "public" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.cidr_block_pub_subnet
  availability_zone = var.availability_zone_pub_subnet

  tags = {
    Name = var.Name_pub_subnet
  }
}

# create aws private subnet

resource "aws_subnet" "private" {
  vpc_id     = aws_vpc.main.id
  cidr_block = var.cidr_block_pvt_subnet
  availability_zone = var.availability_zone_pvt_subnet

  tags = {
    Name = var.Name_pvt_subnet
  }
}

# create internet gateway

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = var.Name_IGW
  }
}

# create a public route table

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.cidr_block_pub_rt
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = var.Name_pub_rt
  }
}

# public associate route table

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# Create elastic ip address

resource "aws_eip" "lb" {
  domain   = var.Domain_EIP

  tags = {
    Name = var.Name_EIP
  }
}

# Create NAT gateway

resource "aws_nat_gateway" "example" {
  subnet_id     = aws_subnet.public.id
  allocation_id = aws_eip.lb.id

  tags = {
    Name = var.Name_NAT_GW
  }
}

# create a private route table

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = var.cidr_block_pvt_rt
    gateway_id = aws_nat_gateway.example.id
  }

  tags = {
    Name = var.Name_pvt_rt
  }
}

# private associate route table

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.private.id
  route_table_id = aws_route_table.private.id
}

# create instacne in public subnet

resource "aws_instance" "public_instance" {
  ami           = var.ami_pub_ec2
  instance_type = var.instance_type_pub_ec2
  key_name = var.key_name_pub_ec2
  subnet_id = aws_subnet.public.id
  associate_public_ip_address = true
  

  tags = {
    Name = var.Name_pub_ec2
  }
}

resource "aws_instance" "private_instance" {
  ami           = var.ami_pvt_ec2
  instance_type = var.instance_type_pvt_ec2
  key_name = var.key_name_pvt_ec2
  subnet_id = aws_subnet.private.id
  associate_public_ip_address = false
  

  tags = {
    Name = var.Name_pvt_ec2
  }
}
# vpc variables

variable "cidr_block_vpc" {
  description = "cidr block for vpc"
}

variable "instance_tenancy" {
  description = "vpc tenancy"
}

variable "Name_vpc" {
  description = "vpc name"
}

# public subnet variables

variable "cidr_block_pub_subnet" {
  description = "subnet cidr block"
}

variable "availability_zone_pub_subnet" {
  description = "subnet availability zone"
}

variable "Name_pub_subnet" {
  description = "subnet name"
}

# private subnet variables

variable "cidr_block_pvt_subnet" {
  description = "subnet cidr block"
}

variable "availability_zone_pvt_subnet" {
  description = "subnet availability zone"
}

variable "Name_pvt_subnet" {
  description = "subnet name"
}

# internet gateway variables

variable "Name_IGW" {
  description = "IGW name"
}

# public route table variables

variable "cidr_block_pub_rt" {
  description = "public route table cidr block"
}

variable "Name_pub_rt" {
  description = "public route table name"
}

# elastic ip address variables

variable "Domain_EIP" {
  description = "domain of elastic IP"
}

variable "Name_EIP" {
  description = "Elastic IP name"
}

# NAT gateway variables

variable "Name_NAT_GW" {
  description = "NAT gateway name"
}

# private route table variables

variable "cidr_block_pvt_rt" {
  description = "private route table cidr block"
}

variable "Name_pvt_rt" {
  description = "private route table name"
}

# public ec2 instance variable

variable "ami_pub_ec2" {
  description = "public instance ami"
}

variable "instance_type_pub_ec2" {
  description = "public instance type"
}

variable "key_name_pub_ec2" {
  description = "public instamce key pair"
}

variable "Name_pub_ec2" {
  description = "public ec2 instance name"
}

# private ec2 instance variable

variable "ami_pvt_ec2" {
  description = "private instance ami"
}

variable "instance_type_pvt_ec2" {
  description = "private instance type"
}

variable "key_name_pvt_ec2" {
  description = "private instamce key pair"
}

variable "Name_pvt_ec2" {
  description = "private ec2 instance name"
}
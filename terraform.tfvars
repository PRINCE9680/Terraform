# vpc 

cidr_block_vpc ="10.0.0.0/16"
instance_tenancy = "default"
Name_vpc = "prince-vpc"

# public subnet

cidr_block_pub_subnet = "10.0.1.0/24"
availability_zone_pub_subnet = "us-west-1b"
Name_pub_subnet = "prince-public-subnet"

# private subnet

cidr_block_pvt_subnet = "10.0.2.0/24"
availability_zone_pvt_subnet = "us-west-1c"
Name_pvt_subnet = "prince-private-subnet"

# internet gateway

Name_IGW = "prince-IGW"

# public route table

cidr_block_pub_rt = "0.0.0.0/0"
Name_pub_rt = "prince-pub-RT"

# elastic ip address

Domain_EIP = "vpc"
Name_EIP = "prince-EIP"

# NAT gateway

Name_NAT_GW = "prince-NAT-GW"

# private route table

cidr_block_pvt_rt = "0.0.0.0/0"
Name_pvt_rt = "prince-pvt-RT"

# public ec2 instance

ami_pub_ec2 = "ami-0945610b37068d87a"
instance_type_pub_ec2 = "t3.small"
key_name_pub_ec2 = "prince-key-pair"
Name_pub_ec2 = "prince-server-1"

# private ec2 instance

ami_pvt_ec2 = "ami-0fa3a4915333e2850"
instance_type_pvt_ec2 = "t3.small"
key_name_pvt_ec2 = "prince-key-pair"
Name_pvt_ec2 = "prince-server-2"
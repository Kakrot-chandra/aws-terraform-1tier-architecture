resource "aws_vpc" "tier1-vpc" {
    cidr_block = "10.0.0.0/16"
    tags = {
        name = "tier1-vpc"
    }
  
}

resource "aws_subnet" "tier1-sub" {
    vpc_id = aws_vpc.tier1-vpc.id
    cidr_block = "10.0.1.0/24"
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = true

    tags = {
        Name = "tier1-sub"
    }
  
}

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.tier1-vpc.id

    tags = {
      Name = "igw"
    }   
}

resource "aws_route_table" "tier1_rt" {
    vpc_id = aws_vpc.tier1-vpc.id

   route {
    cidr_block ="0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
   }
  
}

resource "aws_route_table_association" "tier1_rt_assoc" {
    subnet_id = aws_subnet.tier1-sub.id
    route_table_id = aws_route_table.tier1_rt.id
}
  
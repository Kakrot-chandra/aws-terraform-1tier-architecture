resource "aws_instance" "tier1-ec2" {
    ami = "ami-0f559c3642608c138"
    instance_type = "t3.micro"

    subnet_id = aws_subnet.tier1-sub.id
    vpc_security_group_ids = [aws_security_group.tier1_sg.id]

    user_data = file("userdata.sh")

    tags = {
      Name = "tier1-ec2"
    }
  
}
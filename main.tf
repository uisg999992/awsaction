provider "aws" {
  region = "ap-northeast-2"
}

resource "aws_vpc" "test" {
    cidr_block = "10.0.0.0/16"
    instance_tenancy = "default"

    tags = {
      Name = "test-vpc"
    }
}


resource "aws_subnet" "subnet-1" {
    vpc_id = aws_vpc.test.id
    cidr_block = "10.0.1.0/24"
    
    tags = {
      Name = "subnet-1"
    }
}



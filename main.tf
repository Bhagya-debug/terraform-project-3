provider "aws" {
  region = "ap-south-1"


}

resource "aws_vpc" "main_vpc" {
  cidr_block = "10.0.0.0/16"


}

resource "aws_subnet" "main_subnet" {
  vpc_id     = aws_vpc.main_vpc.id
  cidr_block = "10.0.1.0/24"



}

resource "aws_internet_gateway" "gate"{
vpc_id = aws_vpc.main_vpc.id

}

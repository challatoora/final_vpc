data "aws_availability_zones" "available"{
    state = "available"
}

data "aws_vpc" "default"{
    default = true
}


data "aws_route_table" "main" {
  vpc_id = "vpc-12345678"
  filter {
    name   = "association.main"
    values = ["true"]
  }
}
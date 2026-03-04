resource "aws_vpc_peering_connection" "foo" {
    count = var.vpc_peering_requeried ? 1 : 0
  #peer_owner_id = var.peer_owner_id
  #Accepter
  peer_vpc_id   = data.aws_vpc.default.id
  #requester
  vpc_id        = aws_vpc.main.id

  auto_accept = true
  
  accepter {
    allow_remote_vpc_dns_resolution = true
  }

  requester {
    allow_remote_vpc_dns_resolution = true
  }
  tags = merge(
        local.common_tags,
        {
            Name = "${var.project}-${var.environment}-default}"
        }
  )
}

resource "aws_route" "public_peering" {
    count = var.vpc_peering_requeried ? 1 : 0
  route_table_id            = aws_route_table.public.id
  destination_cidr_block    = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}

resource "aws_route" "default_peering" {
    count = var.vpc_peering_requeried ? 1 : 0
  route_table_id            = data.aws_route_table.default.id
  destination_cidr_block    = var.vpc_cidr
  vpc_peering_connection_id = aws_vpc_peering_connection.default[count.index].id
}


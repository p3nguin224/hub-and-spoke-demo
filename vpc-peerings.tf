resource "aws_vpc_peering_connection" "hub_spoke0_vpc_peer" {
  # Requester
  vpc_id = aws_vpc.spoke_vpc_0.id

  # Accepter
  peer_vpc_id = aws_vpc.hub_vpc.id

  # spoke vpc 0 is same region so OK
  auto_accept = true
  tags = {
    Name = "hub_spoke0_vpc_peer"
  }
}

resource "aws_route" "hub_to_spoke0_route" {
  route_table_id            = aws_route_table.hub_private_rtb.id
  destination_cidr_block    = var.spoke0_vpc_address_space
  vpc_peering_connection_id = aws_vpc_peering_connection.hub_spoke0_vpc_peer.id
}


resource "aws_route" "spoke0_to_hub_route" {
  route_table_id            = aws_route_table.spoke0_private_rtb.id
  destination_cidr_block    = var.hub_vpc_address_space
  vpc_peering_connection_id = aws_vpc_peering_connection.hub_spoke0_vpc_peer.id
}

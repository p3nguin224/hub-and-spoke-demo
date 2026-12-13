#############################################################
# Singapore 
#############################################################
output "sgp_hub_spoke1_vpc_peer_id" {
  value = aws_vpc_peering_connection.sgp_hub_spoke1_vpc_peer.id
}


output "sgp_hub_spoke2_vpc_peer_id" {
  value = aws_vpc_peering_connection.sgp_hub_spoke2_vpc_peer.id
}


#############################################################
# Tokyo 
#############################################################
output "tky_hub_spoke1_vpc_peer_id" {
  value = aws_vpc_peering_connection.tky_hub_spoke1_vpc_peer.id
}

output "tky_hub_spoke2_vpc_peer_id" {
  value = aws_vpc_peering_connection.tky_hub_spoke2_vpc_peer.id
}

output "sgp_hub_tky_spoke1_vpc_peer_3_id" {
  value = aws_vpc_peering_connection.sgp_hub_tky_spoke1_vpc_peer_3.id
}


#############################################################
# Ireland 
#############################################################
output "irl_hub_spoke1_vpc_peer_id" {
  value = aws_vpc_peering_connection.irl_hub_spoke1_vpc_peer.id
}

output "irl_hub_spoke2_vpc_peer_id" {
  value = aws_vpc_peering_connection.irl_hub_spoke2_vpc_peer.id
}

output "sgp_hub_irl_spoke2_vpc_peer_3_id" {
  value = aws_vpc_peering_connection.sgp_hub_irl_spoke2_vpc_peer_3.id
}

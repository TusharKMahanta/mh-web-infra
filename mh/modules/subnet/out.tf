output "subnet_id" {
    description = "The ID of the Subnet created in the specified region."
    value       = aws_subnet.mh-private-subnet-rs.id
}

output "public_subnet_id" {
    description = "The ID of the Subnet created in the specified region."
    value       = aws_subnet.mh-public-subnet-rs.id
}
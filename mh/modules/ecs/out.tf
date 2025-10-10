output "ecs_cluster_arn" {
    description = "The ID of the VPC"
    value       = aws_ecs_cluster.mh-ecs-cluster-rs.arn
}
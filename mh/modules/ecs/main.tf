
# 5. ECS Cluster
resource "aws_ecs_cluster" "mh-ecs-cluster-rs" {
  name = "${var.resource.tag}-ecs-cluster"
  tags = {
    Name = "${var.resource.tag}-ecs-cluster"
  }
}
# 6. ECS Cluster capacity providers
resource "aws_ecs_cluster_capacity_providers" "mh-aws_ecs_cluster_capacity_providers" {
  cluster_name = aws_ecs_cluster.mh-ecs-cluster-rs.name

  capacity_providers = ["FARGATE"]

  default_capacity_provider_strategy {
    base              = 1
    weight            = 100
    capacity_provider = "FARGATE"
  }
}
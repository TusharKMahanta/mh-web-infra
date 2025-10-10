# 1. Security Group
resource "aws_security_group" "mh-security-group" {
  name        = "${var.resource.tag}-security-group"
  description = "Allow SSH"
  vpc_id      = var.resource.vpc_id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  # HTTP
  ingress {
    description = "Allow HTTP"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# 2. ECS Task Definition
resource "aws_ecs_task_definition" "mh-ui-service-app" {
  family                   = var.resource.task_definition
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"
  execution_role_arn       = aws_iam_role.mh-ecs-aws-iam-role.arn

  container_definitions = jsonencode([{
    name      = "app"
    image     = var.resource.image
    essential = true
    portMappings = [{
      containerPort = 8080
      hostPort      = 8080
    }]
  }])
}

# 3. Attach ECS Task Execution Role Policy
resource "aws_iam_role_policy_attachment" "mh-ecs-task-exec-attach" {
  role       = aws_iam_role.mh-ecs-aws-iam-role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# 4. ECS Service
resource "aws_ecs_service" "mh-service" {
  name            = "${var.resource.tag}-service"
  cluster        = var.resource.ecs_cluster
  launch_type     = "FARGATE"
  task_definition = aws_ecs_task_definition.mh-ui-service-app.arn
  desired_count   = 2

  network_configuration {
    subnets         = [var.resource.subnet_id]
    assign_public_ip = false
    security_groups = [aws_security_group.mh-security-group.id]
  }
  load_balancer {
    target_group_arn = var.resource.aws_lb_target_group_arn
    container_name   = "app"
    container_port   = 8080
  }
}

# 5. ECS Task Execution Role
resource "aws_iam_role" "mh-ecs-aws-iam-role" {
  name = "${var.resource.tag}-ecs-task-execution-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Principal = { Service = "ecs-tasks.amazonaws.com" }
      Effect    = "Allow"
    }]
  })
}

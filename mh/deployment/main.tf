module "task-deployment-mumbai" {
  source = "../modules/task-deployment"
  region = "ap-south-1"
  resource = {
    vpc_id = "vpc-0bf3ea96bfb5d914e"
    subnet_id = "subnet-0196fb91feaa3ec24"
    ecs_cluster = "arn:aws:ecs:ap-south-1:466891018650:cluster/mh-mumbai-ecs-cluster"
    task_definition = "mh-ui-service-task"
    image = "docker.io/tushark1704/mh-ui-service:latest"
    tag           = "mh-mumbai"
  }
}

/*
module "task-deployment-singapore" {
  source = "../modules/task-deployment"
  region = "ap-southeast-1"
  resource = {
    vpc_id = "vpc-06714f6fe27156cbd"
    subnet_id = "subnet-0382d4f4323f37360"
    ecs_cluster = "arn:aws:ecs:ap-southeast-1:466891018650:cluster/mh-singapore-ecs-cluster"
    task_definition = "mh-ui-service-task"
    image = "docker.io/tushark1704/mh-ui-service:latest"
    tag           = "mh-singapore"
  }
}
*/

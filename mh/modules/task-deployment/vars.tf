variable "region" {
  description = "The AWS Region"
  type = string 
}
variable "resource" {
  description = "The Task deployment configuration."
  type = object({
    vpc_id = string
    subnet_id = string
    ecs_cluster = string
    task_definition = string
    aws_lb_target_group_arn = string
    image = string
    tag = string
  })
}
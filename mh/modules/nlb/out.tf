output "nlb_target_group_arn" {
    description = "The ID of the VPC"
    value       = aws_lb_target_group.ecs_tg.arn
}
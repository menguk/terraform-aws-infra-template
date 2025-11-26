output "vpc_id" {
  value = module.vpc.vpc_id
}

output "alb_dns_name" {
  value = module.ec2_app.alb_dns_name
}

output "rds_endpoint" {
  value = module.rds.rds_endpoint
}


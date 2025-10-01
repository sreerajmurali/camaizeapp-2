output "amplify_app_id" {
  value = module.amplify.app_id
}

output "api_gateway_url" {
  value = module.api_gateway.invoke_url
}

output "app_lb_dns_name" {
  value = module.app_lb.dns_name
}

output "network_lb_dns_name" {
  value = module.network_lb.dns_name
}

output "ec2_instance_id" {
  value = module.ec2.instance_id
}

output "bedrock_endpoint" {
  value = module.bedrock.endpoint
}

output "iam_role_arn" {
  value = module.iam.role_arn
}

output "cloudwatch_log_group" {
  value = module.cloudwatch.log_group_name
}

output "cloudtrail_trail_arn" {
  value = module.cloudtrail.trail_arn
}

output "azure_app_registration_id" {
  value = module.azure_app_registration.app_registration_id
}
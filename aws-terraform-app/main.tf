provider "aws" {
  region = var.aws_region
}

provider "azurerm" {
  features {}
}

module "amplify" {
  source = "./modules/amplify"
}

module "api_gateway" {
  source = "./modules/api_gateway"
}

module "app_lb" {
  source = "./modules/app_lb"
}

module "network_lb" {
  source = "./modules/network_lb"
}

module "ec2" {
  source = "./modules/ec2"
}

module "bedrock" {
  source = "./modules/bedrock"
}

module "iam" {
  source = "./modules/iam"
}

module "cloudwatch" {
  source = "./modules/cloudwatch"
}

module "cloudtrail" {
  source = "./modules/cloudtrail"
}

module "azure_app_registration" {
  source = "./modules/azure_app_registration"
}

output "amplify_app_id" {
  value = module.amplify.app_id
}

output "api_gateway_id" {
  value = module.api_gateway.api_id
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
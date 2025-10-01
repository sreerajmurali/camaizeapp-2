resource "aws_vpc" "prod_vpc" {
  cidr_block = var.vpc_cidr
}

resource "aws_subnet" "prod_subnet" {
  count                   = var.subnet_count
  vpc_id                 = aws_vpc.prod_vpc.id
  cidr_block             = element(var.subnet_cidrs, count.index)
  availability_zone      = element(var.availability_zones, count.index)
  map_public_ip_on_launch = true
}

module "amplify" {
  source = "../../modules/amplify"
  app_name = var.app_name
  environment = "prod"
}

module "api_gateway" {
  source = "../../modules/api_gateway"
  api_name = var.api_name
}

module "app_lb" {
  source = "../../modules/app_lb"
  lb_name = var.app_lb_name
}

module "network_lb" {
  source = "../../modules/network_lb"
  lb_name = var.network_lb_name
}

module "ec2" {
  source = "../../modules/ec2"
  instance_type = var.ec2_instance_type
  ami = var.ec2_ami
}

module "bedrock" {
  source = "../../modules/bedrock"
}

module "iam" {
  source = "../../modules/iam"
}

module "cloudwatch" {
  source = "../../modules/cloudwatch"
}

module "cloudtrail" {
  source = "../../modules/cloudtrail"
}

module "azure_app_registration" {
  source = "../../modules/azure_app_registration"
}

output "vpc_id" {
  value = aws_vpc.prod_vpc.id
}

output "subnet_ids" {
  value = aws_subnet.prod_subnet[*].id
}
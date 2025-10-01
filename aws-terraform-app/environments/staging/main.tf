resource "aws_vpc" "staging_vpc" {
  cidr_block = var.vpc_cidr
}

resource "aws_subnet" "staging_subnet" {
  vpc_id            = aws_vpc.staging_vpc.id
  cidr_block        = var.subnet_cidr
  availability_zone = var.availability_zone
}

module "amplify" {
  source = "../../modules/amplify"
  app_name = var.app_name
  environment = "staging"
}

module "api_gateway" {
  source = "../../modules/api_gateway"
  api_name = var.api_name
}

module "app_lb" {
  source = "../../modules/app_lb"
  name = "${var.app_name}-app-lb"
}

module "network_lb" {
  source = "../../modules/network_lb"
  name = "${var.app_name}-network-lb"
}

module "ec2" {
  source = "../../modules/ec2"
  instance_type = var.instance_type
  ami = var.ami
  subnet_id = aws_subnet.staging_subnet.id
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
  value = aws_vpc.staging_vpc.id
}

output "subnet_id" {
  value = aws_subnet.staging_subnet.id
}
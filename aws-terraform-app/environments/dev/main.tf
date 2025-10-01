resource "aws_vpc" "dev_vpc" {
  cidr_block = var.vpc_cidr
}

resource "aws_subnet" "dev_subnet" {
  vpc_id            = aws_vpc.dev_vpc.id
  cidr_block        = var.subnet_cidr
  availability_zone = var.availability_zone
}

module "amplify" {
  source = "../../modules/amplify"
  vpc_id = aws_vpc.dev_vpc.id
}

module "api_gateway" {
  source = "../../modules/api_gateway"
}

module "app_lb" {
  source = "../../modules/app_lb"
  vpc_id = aws_vpc.dev_vpc.id
}

module "network_lb" {
  source = "../../modules/network_lb"
  vpc_id = aws_vpc.dev_vpc.id
}

module "ec2" {
  source = "../../modules/ec2"
  subnet_id = aws_subnet.dev_subnet.id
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
  value = aws_vpc.dev_vpc.id
}

output "subnet_id" {
  value = aws_subnet.dev_subnet.id
}
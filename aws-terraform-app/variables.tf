variable "aws_region" {
  description = "The AWS region to deploy resources."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "The environment for the deployment (dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "amplify_app_name" {
  description = "The name of the AWS Amplify application."
  type        = string
}

variable "api_gateway_name" {
  description = "The name of the API Gateway."
  type        = string
}

variable "ec2_instance_type" {
  description = "The type of EC2 instance to launch."
  type        = string
  default     = "t2.micro"
}

variable "key_pair_name" {
  description = "The name of the key pair to use for EC2 instances."
  type        = string
}

variable "bedrock_model" {
  description = "The AWS Bedrock model to use."
  type        = string
}

variable "cloudwatch_log_group_name" {
  description = "The name of the CloudWatch log group."
  type        = string
}

variable "cloudtrail_s3_bucket" {
  description = "The S3 bucket for CloudTrail logs."
  type        = string
}

variable "azure_app_registration_name" {
  description = "The name of the Azure App Registration."
  type        = string
}
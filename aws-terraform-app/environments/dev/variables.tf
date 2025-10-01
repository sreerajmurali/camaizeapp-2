variable "aws_region" {
  description = "The AWS region where resources will be deployed."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "The environment for the deployment (e.g., dev, staging, prod)."
  type        = string
  default     = "dev"
}

variable "instance_type" {
  description = "The type of EC2 instance to launch."
  type        = string
  default     = "t2.micro"
}

variable "ami_id" {
  description = "The AMI ID to use for the EC2 instance."
  type        = string
}

variable "key_name" {
  description = "The name of the key pair to use for the EC2 instance."
  type        = string
}

variable "enable_cloudwatch" {
  description = "Enable CloudWatch monitoring."
  type        = bool
  default     = true
}

variable "enable_cloudtrail" {
  description = "Enable CloudTrail logging."
  type        = bool
  default     = true
}

variable "api_gateway_stage" {
  description = "The stage name for the API Gateway."
  type        = string
  default     = "dev"
}

variable "amplify_app_name" {
  description = "The name of the Amplify application."
  type        = string
}

variable "azure_app_id" {
  description = "The Application ID for Azure App Registration."
  type        = string
}

variable "bedrock_model" {
  description = "The model to use for AWS Bedrock."
  type        = string
}
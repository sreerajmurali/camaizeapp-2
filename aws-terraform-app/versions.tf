terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
    azure = {
      source  = "hashicorp/azurerm"
      version = "~> 2.0"
    }
  }
}
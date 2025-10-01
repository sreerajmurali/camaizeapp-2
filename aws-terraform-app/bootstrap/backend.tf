resource "aws_s3_bucket" "tf_state" {
  bucket = "my-terraform-state-bucket" # Change to a unique bucket name

  versioning {
    enabled = true
  }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }
}

resource "aws_dynamodb_table" "tf_lock" {
  name         = "my-terraform-lock-table" # Change to a unique table name
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}

terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket"      # Must match the bucket above
    key            = "global/bootstrap/terraform.tfstate"
    region         = "us-east-1"                      # Change to your AWS region
    dynamodb_table = "my-terraform-lock-table"        # Must match the table above
    encrypt        = true
  }
}
resource "aws_cloudtrail" "main" {
  name                          = var.trail_name
  s3_bucket_name                = var.s3_bucket_name
  is_multi_region_trail         = true
  enable_log_file_validation     = true
  include_global_service_events  = true
  enable_logging                 = true

  tags = {
    Environment = var.environment
  }
}

resource "aws_s3_bucket" "cloudtrail_bucket" {
  bucket = var.s3_bucket_name

  versioning {
    enabled = true
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_cloudtrail_event_data_store" "main" {
  name                          = "${var.trail_name}-event-data-store"
  s3_bucket_name                = var.s3_bucket_name
  retention_period_in_days      = var.retention_period
}

output "cloudtrail_arn" {
  value = aws_cloudtrail.main.arn
}

output "cloudtrail_bucket" {
  value = aws_s3_bucket.cloudtrail_bucket.id
}
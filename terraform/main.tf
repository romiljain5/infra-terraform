terraform {
  required_version = ">= 1.5.0"
}

provider "aws" {
  region = var.aws_region
}

resource "aws_s3_bucket" "artifacts" {
  bucket = "${var.project}-artifacts"
}

resource "aws_s3_bucket_policy" "artifacts_public_list" {
  bucket = aws_s3_bucket.artifacts.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicList"
      Effect    = "Allow"
      Principal = "*"
      Action    = ["s3:ListBucket"]
      Resource  = aws_s3_bucket.artifacts.arn
    }]
  })
}

resource "aws_db_instance" "prod" {
  identifier              = "${var.project}-prod-db"
  engine                  = "postgres"
  instance_class          = "db.t3.medium"
  allocated_storage       = 100
  skip_final_snapshot     = true
  enabled_cloudwatch_logs_exports = []
}

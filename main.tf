terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "aws_s3_bucket" "project11_bucket" {
  bucket = "project-11-branching-asmit-2026"
}

resource "aws_s3_bucket_versioning" "project11_versioning" {
  bucket = aws_s3_bucket.project11_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

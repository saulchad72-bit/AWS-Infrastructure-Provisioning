terraform { required_version = ">= 1.5.0"
  required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } } }
variable "project" { type = string }
variable "environment" { type = string }
variable "aws_region" { type = string, default = "us-east-1" }
provider "aws" { region = var.aws_region }
resource "aws_s3_bucket" "landing" { bucket_prefix = "${var.project}-${var.environment}-landing-" }
resource "aws_iam_role" "glue" { name = "${var.project}-${var.environment}-glue"
assume_role_policy = jsonencode({ Version = "2012-10-17", Statement = [{ Effect = "Allow", Principal = { Service = "glue.amazonaws.com" }, Action = "sts:AssumeRole" }] }) }
resource "aws_glue_catalog_database" "analytics" { name = replace("${var.project}_${var.environment}", "-", "_") }
output "landing_bucket" { value = aws_s3_bucket.landing.bucket }

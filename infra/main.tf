terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "private_a" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "${var.region}a"
}

resource "aws_subnet" "private_b" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "${var.region}b"
}

resource "aws_eks_cluster" "shop" {
  name     = "bookshop"
  role_arn = var.cluster_role_arn

  vpc_config {
    subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]
  }
}

resource "aws_db_subnet_group" "shop" {
  name       = "bookshop"
  subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]
}

resource "aws_db_instance" "shop" {
  identifier           = "bookshop"
  engine               = "postgres"
  engine_version       = "17"
  instance_class       = "db.t4g.medium"
  allocated_storage    = 50
  db_subnet_group_name = aws_db_subnet_group.shop.name
  username             = "shop"
  manage_master_user_password = true
}

resource "aws_elasticache_cluster" "cache" {
  cluster_id      = "bookshop-cache"
  engine          = "redis"
  node_type       = "cache.t4g.small"
  num_cache_nodes = 1
}

resource "aws_sqs_queue" "orders" {
  name                       = "bookshop-orders"
  visibility_timeout_seconds = 60
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.orders_dlq.arn
    maxReceiveCount     = 5
  })
}

resource "aws_sqs_queue" "orders_dlq" {
  name = "bookshop-orders-dlq"
}

resource "aws_s3_bucket" "covers" {
  bucket = "bookshop-covers"
}

resource "aws_cloudfront_distribution" "covers" {
  enabled = true

  origin {
    domain_name = aws_s3_bucket.covers.bucket_regional_domain_name
    origin_id   = "covers"
  }

  default_cache_behavior {
    target_origin_id       = "covers"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    cache_policy_id        = "658327ea-f89d-4fab-a63d-7e88639e58f6"
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
}

variable "region" {
  description = "AWS region for the bookshop."
  type        = string
  default     = "eu-west-1"
}

variable "cluster_role_arn" {
  description = "IAM role the EKS cluster runs as."
  type        = string
}

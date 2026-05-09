variable "aws_region" {
  description = "The AWS region to deploy our infrastructure in"
  default     = "ap-south-1"
}

variable "project_name" {
  description = "The base name for our project resources"
  default     = "serverless-log-processor"
}

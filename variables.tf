variable "region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "aws_endpoint_url" {
  description = "AWS endpoint URL (LocalStack)"
  type        = string
  default     = "https://localstack.arpanode.fr"
}

variable "bucket_name" {
  description = "Name of the S3 bucket"
  type        = string
  default     = "tp-cloud-bucket"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}
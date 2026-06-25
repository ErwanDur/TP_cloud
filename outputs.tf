output "bucket_name" {
  description = "Name of the S3 bucket"
  value       = aws_s3_bucket.main.bucket
}

output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.main.id
}
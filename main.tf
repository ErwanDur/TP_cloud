resource "aws_s3_bucket" "main" {
  bucket = var.bucket_name
}

resource "aws_instance" "main" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = var.instance_type
}
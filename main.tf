# Generate a random string to ensure bucket name uniqueness
resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "media_upload" {
  bucket = "${var.project_name}-uploads-${random_id.bucket_suffix.hex}"
  
  # Prevent accidental deletion 
  lifecycle {
    prevent_destroy = false # Set to true once you're in production
  }
}

# Enable versioning 
resource "aws_s3_bucket_versioning" "media_versioning" {
  bucket = aws_s3_bucket.media_upload.id
  versioning_configuration {
    status = "Enabled"
  }
}
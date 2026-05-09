output "s3_bucket_name" {
  description = "The name of your newly created S3 bucket"
  value       = aws_s3_bucket.log_bucket.bucket
}

output "dynamodb_table_name" {
  description = "The name of your DynamoDB table"
  value       = aws_dynamodb_table.log_data.name
}

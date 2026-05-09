resource "aws_dynamodb_table" "log_data" {
  name         = "LogData"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LogID"

  attribute {
    name = "LogID"
    type = "S"
  }
}

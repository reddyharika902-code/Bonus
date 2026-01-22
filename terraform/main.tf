provider "aws" {
  region = "us-east-1"
}

resource "aws_s3_bucket" "csv_bucket" {
  bucket = "product-vector-csv-bucket"
}

resource "aws_db_instance" "mysql" {
  allocated_storage = 20
  engine = "mysql"
  instance_class = "db.t3.micro"
  name = "products_db"
  username = "admin"
  password = "password123"
  skip_final_snapshot = true
}

resource "aws_lambda_function" "search_products" {
  function_name = "search_products"
  handler = "lambda_handler.lambda_handler"
  runtime = "python3.10"
  role = aws_iam_role.lambda_role.arn
  filename = "lambda.zip"
}

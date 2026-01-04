output "api_url" {
  description = "The URL for the Turborepo remote cache API (use as TURBO_API)"
  value       = aws_lambda_function_url.cache.function_url
}

output "s3_bucket_name" {
  description = "Name of the S3 bucket storing cache artifacts"
  value       = aws_s3_bucket.cache.id
}

output "s3_bucket_arn" {
  description = "ARN of the S3 bucket"
  value       = aws_s3_bucket.cache.arn
}

output "lambda_function_name" {
  description = "Name of the Lambda function"
  value       = aws_lambda_function.cache.function_name
}

output "lambda_function_arn" {
  description = "ARN of the Lambda function"
  value       = aws_lambda_function.cache.arn
}

output "lambda_role_arn" {
  description = "ARN of the Lambda IAM role"
  value       = aws_iam_role.lambda.arn
}

output "turbo_config" {
  description = "Configuration to add to .turbo/config.json"
  value = jsonencode({
    apiurl = trimsuffix(aws_lambda_function_url.cache.function_url, "/")
  })
}

output "environment_variables" {
  description = "Environment variables to set for Turborepo (TURBO_TOKEN should be set separately from secrets)"
  value = {
    TURBO_API    = trimsuffix(aws_lambda_function_url.cache.function_url, "/")
    TURBO_TEAM   = "team_${var.project_name}"
    TURBO_TOKEN  = "(use same value as turbo_token variable)"
  }
}

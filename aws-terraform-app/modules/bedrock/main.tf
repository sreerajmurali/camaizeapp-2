resource "aws_bedrock_model" "example" {
  model_id = var.model_id
  role_arn = aws_iam_role.bedrock_role.arn
}

resource "aws_iam_role" "bedrock_role" {
  name               = "bedrock_role"
  assume_role_policy = data.aws_iam_policy_document.bedrock_assume_role_policy.json
}

data "aws_iam_policy_document" "bedrock_assume_role_policy" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["bedrock.amazonaws.com"]
    }
  }
}

resource "aws_iam_policy" "bedrock_policy" {
  name        = "bedrock_policy"
  description = "Policy for AWS Bedrock access"
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "bedrock:InvokeModel",
          "bedrock:ListModels"
        ]
        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "bedrock_policy_attachment" {
  policy_arn = aws_iam_policy.bedrock_policy.arn
  role       = aws_iam_role.bedrock_role.name
}
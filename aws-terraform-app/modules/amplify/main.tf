resource "aws_amplify_app" "my_amplify_app" {
  name                = var.app_name
  repository          = var.repository_url
  oauth_token         = var.oauth_token
  access_token        = var.access_token
  environment_variables = var.environment_variables

  build_spec = <<EOF
version: 1
frontend:
  phases:
    preBuild:
      commands:
        - npm install
    build:
      commands:
        - npm run build
  artifacts:
    baseDirectory: build
    files:
      - '**/*'
  cache:
    paths:
      - node_modules/**/*
EOF

  tags = var.tags
}

resource "aws_amplify_branch" "main_branch" {
  app_id = aws_amplify_app.my_amplify_app.id
  branch_name = "main"
  enable_auto_build = true
}

resource "aws_amplify_branch" "dev_branch" {
  app_id = aws_amplify_app.my_amplify_app.id
  branch_name = "dev"
  enable_auto_build = true
}

output "amplify_app_id" {
  value = aws_amplify_app.my_amplify_app.id
}

output "amplify_app_url" {
  value = aws_amplify_app.my_amplify_app.default_domain
}
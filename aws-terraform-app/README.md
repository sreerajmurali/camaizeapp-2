# AWS Terraform Application

This project is designed to provision an application environment on AWS using Terraform. It utilizes various AWS services including Amplify, API Gateway, Load Balancers, EC2 instances, AWS Bedrock, IAM, CloudWatch, and CloudTrail, along with Azure App Registration for Single Sign-On (SSO).

## Project Structure

```
aws-terraform-app
├── modules
│   ├── amplify
│   ├── api_gateway
│   ├── app_lb
│   ├── network_lb
│   ├── ec2
│   ├── bedrock
│   ├── iam
│   ├── cloudwatch
│   ├── cloudtrail
│   └── azure_app_registration
├── environments
│   ├── dev
│   ├── staging
│   └── prod
├── variables.tf
├── outputs.tf
├── main.tf
├── providers.tf
├── versions.tf
└── README.md
```

## Modules

- **Amplify**: Configuration for AWS Amplify to host and manage web applications.
- **API Gateway**: Defines REST APIs and methods, integrating with backend services.
- **Application Load Balancer**: Sets up an Application Load Balancer with listeners and routing rules.
- **Network Load Balancer**: Configures a Network Load Balancer for TCP traffic.
- **EC2**: Provisions EC2 instances with specified configurations.
- **AWS Bedrock**: Configuration for AWS Bedrock services.
- **IAM**: Manages IAM roles, policies, and users.
- **CloudWatch**: Sets up monitoring and logging resources.
- **CloudTrail**: Configures logging for API calls and account activity.
- **Azure App Registration**: Enables SSO integration.

## Environments

This project supports multiple environments:

- **Development**: Configuration for the development environment.
- **Staging**: Configuration for the staging environment.
- **Production**: Configuration for the production environment.

## Usage

1. **Install Terraform**: Ensure you have Terraform installed on your machine.
2. **Configure AWS Credentials**: Set up your AWS credentials to allow Terraform to provision resources.
3. **Select Environment**: Navigate to the desired environment directory (e.g., `environments/dev`).
4. **Initialize Terraform**: Run `terraform init` to initialize the working directory.
5. **Plan the Deployment**: Execute `terraform plan` to see the resources that will be created.
6. **Apply the Configuration**: Run `terraform apply` to provision the resources.

## Contributing

Contributions are welcome! Please submit a pull request or open an issue for any enhancements or bug fixes.

## License

This project is licensed under the MIT License. See the LICENSE file for details.
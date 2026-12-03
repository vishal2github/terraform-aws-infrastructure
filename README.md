# Terraform AWS Infrastructure

Reusable and modular Terraform configurations for provisioning AWS infrastructure.  

This repository demonstrates how to build AWS infrastructure using reusable Terraform modules and practical deployment examples.

## Repository structure
<pre>
terraform-aws-infrastructure/
├── modules/    # Reusable Terraform modules
├── examples/   # Complete working infrastructure examples
└── README.md
</pre>

## Modules

The **modules/** directory contains reusable Terraform building blocks.  

Each module is designed to be:
- Independent and focused on specific infrastructure responsibilities.
- Configurable through input variables.
- Reusable across different Terraform configurations.

## Available modules

- **ec2** – Provisions an EC2 instance, security group, and web server configuration.
- **vpc** – Provisions a VPC, public subnets, Internet Gateway, and public routing.

## Examples

The **examples/** directory contains complete Terraform configurations demonstrating how to combine reusable modules.  

These examples are fully runnable and intended to showcase best practices for module composition.

## Available examples

**web-app**
- Creates an AWS VPC with multiple public subnets.
- Deploys an EC2 instance into the first public subnet.
- Configures internet connectivity.
- Installs Apache HTTP Server using EC2 User Data.
- Hosts a basic static webpage.

## Prerequisites

Before deploying the infrastructure, ensure you have:
- Terraform CLI (version 1.2.0 or later).
- AWS CLI installed and configured.
- An AWS account with sufficient permissions.
- An existing EC2 key pair in the selected AWS region.
- An AWS CLI profile configured for authentication.

## AWS Authentication

This example uses an AWS CLI profile named **terraform-sso**.

Authenticate using: `aws sso login --profile terraform-sso`  
Verify authenticaion: `aws sts get-caller-identity --profile terraform-sso`  

Note:
- Use your AWS CLI profile name in place of 'terraform-sso'.
- Ensure the profile is configured correctly and has the required AWS permissions.  

## Deployment

**1. Clone the repository**  
`git clone https://github.com/vishal2github/terraform-aws-infrastructure.git`

**2. Navigate to the web application example**  
`cd terraform-aws-infrastructure/examples/web-app`  

The repository includes a **terraform.tfvars** file. Update its values before deployment, especially `ssh_allowed_cidr`, using your actual public IPv4 address with `/32`.

**3. Initialize Terraform**  
`terraform init`

**4. Format Terraform configurations**  
`terraform fmt -recursive`  

This command can also be executed from the repository root.

**5. Validate the configuration**  
`terraform validate`

**6. Preview infrastructure changes**  
`terraform plan`  

Review the execution plan before provisioning.

**7. Apply configuration**  
`terraform apply`

**8. Access the webpage**  
After successful deployment, retrieve the EC2 public IP from the Terraform outputs.  

Access the webpage using:  
`http://<EC2_PUBLIC_IP>`

## Security Considerations

- Restrict SSH access to your actual public IP using a `/32` CIDR.
- Avoid exposing SSH access to the entire internet.
- Keep AWS credentials and sensitive configuration files out of version control.
- Review Terraform execution plans before applying changes.
- Use IMDSv2 for EC2 instance metadata access.

## Data flow
<pre>
terraform.tfvars
        ↓
variables.tf (example)
        ↓
main.tf (example)
        ↓
Module calls
        ↓
variables.tf (module)
        ↓
main.tf (module)
        ↓
AWS Infrastructure
        ↓
outputs.tf (module)
        ↓
Module outputs
</pre>

## Design principles

- **Modularity –** Separate infrastructure responsibilities into reusable modules.
- **Reusability –** Make modules configurable through input variables.
- **Clarity –** Maintain readable and understandable Terraform configurations.
- **Security –** Follow appropriate AWS security practices.
- **Maintainability –** Keep infrastructure configurations organized and consistent.

## Cleanup

To remove the infrastructure created by this example:  
`terraform plan -destroy`  

Review the destruction plan carefully before executing:  
`terraform destroy`  

**Note:** Destroying the infrastructure will remove the resources managed by this Terraform configuration.

## Important Notes

- Avoid hardcoding environment-specific values.
- Keep `.terraform.lock.hcl` committed to version control.
- Do not commit Terraform state files or sensitive variable files.
- Always review Terraform plans before applying (or destroying) infrastructure changes.

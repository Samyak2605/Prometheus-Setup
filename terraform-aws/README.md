# Terraform AWS Infrastructure for Prometheus Stack

This Terraform configuration provisions AWS infrastructure required for the Prometheus monitoring stack.

## Prerequisites

- AWS CLI configured with appropriate credentials
- Terraform >= 1.0 installed
- Valid AWS key pair created
- VPC and subnet IDs available

## Configuration

1. Update the values in `vars/ec2.tfvars`:
   - Replace `your-key-name` with your actual AWS key pair name
   - Replace `vpc-xxxxxxxxx` with your actual VPC ID
   - Replace `subnet-xxxxxxxxx` with your actual subnet ID
   - Modify other values as needed for your environment

## Usage

1. Initialize Terraform:
   ```bash
   cd terraform-aws/prometheus-stack/
   terraform init
   ```

2. Format and validate configuration:
   ```bash
   terraform fmt
   terraform validate
   ```

3. Plan the deployment:
   ```bash
   terraform plan --var-file=../vars/ec2.tfvars
   ```

4. Apply the configuration:
   ```bash
   terraform apply --var-file=../vars/ec2.tfvars
   ```

5. Destroy the infrastructure when done:
   ```bash
   terraform destroy --var-file=../vars/ec2.tfvars
   ```

## Resources Created

- EC2 instance with Docker and Docker Compose pre-installed
- Security group with ports open for:
  - SSH (22)
  - Prometheus (9090)
  - Alert Manager (9093)
  - Node Exporter (9100)
  - Grafana (3000)

## Outputs

- `instance_public_ip`: Public IP address of the EC2 instance
- `instance_public_dns`: Public DNS name of the EC2 instance
- `instance_state`: Current state of the EC2 instance
- `security_group_id`: ID of the created security group

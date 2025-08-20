# Prometheus Observability Stack

A comprehensive monitoring and alerting solution using Prometheus, Grafana, Alert Manager, and Node Exporter deployed with Docker Compose on AWS EC2.

## 🏗️ Architecture Overview

This project sets up a complete observability stack with the following components:

- **Prometheus**: Time-series database and monitoring system
- **Grafana**: Data visualization and dashboarding
- **Alert Manager**: Alert routing and notification management
- **Node Exporter**: System metrics collector
- **Terraform**: Infrastructure as Code for AWS resources

## 📋 Prerequisites

Before starting, ensure you have:

- AWS Account with appropriate permissions
- AWS CLI configured with your credentials
- Terraform >= 1.0 installed
- Valid AWS key pair created
- Basic understanding of Docker and AWS

## 🚀 Quick Start

### Step 1: Clone and Setup

```bash
git clone <repository-url>
cd prometheus-setup
```

### Step 2: Configure AWS Infrastructure

1. Update `terraform-aws/vars/ec2.tfvars` with your AWS details:

```hcl
# EC2 Instance Variables
region         = "us-west-2"
ami_id         = "ami-03fd0aa14bd102718"  # Ubuntu 24.04 LTS for us-west-2
instance_type  = "t4g.micro"
key_name       = "your-aws-key-name"      # Replace with your key name
instance_count = 1
volume_size    = 20

# VPC Configuration - Replace with your VPC and subnet IDs
vpc_id     = "vpc-xxxxxxxxx"
subnet_ids = ["subnet-xxxxxxxxx"]

# Tags
name        = "prometheus-stack"
owner       = "your-name"
environment = "dev"
cost_center = "monitoring-project"
application = "monitoring"
```

### Step 3: Deploy Infrastructure

```bash
cd terraform-aws/prometheus-stack/

# Initialize Terraform
terraform init

# Format and validate
terraform fmt
terraform validate

# Plan deployment
terraform plan --var-file=../vars/ec2.tfvars

# Deploy
terraform apply --var-file=../vars/ec2.tfvars
```

Save the output IP address for the next steps.

### Step 4: Connect to EC2 Instance

```bash
ssh -i ~/.ssh/your-key-name.pem ubuntu@<PUBLIC_IP>
```

### Step 5: Deploy Prometheus Stack

```bash
# Clone the repository on EC2
git clone <repository-url>
cd prometheus-setup

# Update configuration with server IP
make all

# Start the monitoring stack
sudo docker-compose up -d

# Verify all services are running
sudo docker-compose ps
```

## 🌐 Access the Services

Once deployed, access the following services using your EC2 public IP:

- **Prometheus**: `http://<PUBLIC_IP>:9090`
- **Grafana**: `http://<PUBLIC_IP>:3000` (admin/admin)
- **Alert Manager**: `http://<PUBLIC_IP>:9093`
- **Node Exporter**: `http://<PUBLIC_IP>:9100/metrics`

## 📊 Configure Grafana Dashboard

1. Login to Grafana at `http://<PUBLIC_IP>:3000` with `admin/admin`
2. Add Prometheus as data source:
   - Go to **Connections** → **Add new connection** → **Prometheus**
   - URL: `http://prometheus:9090`
   - Click **Save & Test**

3. Import Node Exporter dashboard:
   - Go to **Dashboards** → **Create Dashboard** → **Import Dashboard**
   - Enter dashboard ID: `10180`
   - Select Prometheus data source
   - Click **Import**

## 🚨 Testing Alerts

### Test High CPU Alert

```bash
# Generate CPU load
openssl speed -multi $(nproc --all) &

# Check alerts in Prometheus at http://<PUBLIC_IP>:9090/alerts
# Check Alert Manager at http://<PUBLIC_IP>:9093

# Stop the load test
kill $(pgrep openssl)
```

### Test High Storage Alert

```bash
# Create a large file to trigger storage alert
dd if=/dev/zero of=testfile_16GB bs=1M count=16384

# Check alerts after a few minutes
# Remove the test file
rm testfile_16GB
```

## 📁 Project Structure

```
prometheus-setup/
├── alertmanager/
│   └── alertmanager.yml          # Alert Manager configuration
├── prometheus/
│   ├── alertrules.yml             # Prometheus alert rules
│   ├── prometheus.yml             # Prometheus configuration
│   └── targets.json               # Service discovery targets
├── terraform-aws/
│   ├── modules/
│   │   ├── ec2/                   # EC2 instance module
│   │   └── security-group/        # Security group module
│   ├── prometheus-stack/          # Main Terraform configuration
│   └── vars/
│       └── ec2.tfvars            # Terraform variables
├── docker-compose.yml            # Docker services definition
├── Makefile                      # IP address update automation
└── README.md                     # This file
```

## 🔧 Configuration Details

### Prometheus Configuration

- **Scrape Interval**: 15 seconds
- **Evaluation Interval**: 15 seconds
- **Data Retention**: 200 hours
- **Targets**: Node Exporter, Prometheus itself

### Alert Rules

- **Service Down**: Triggers when any service is unreachable
- **High CPU Load**: Triggers when load average > 1.5
- **High Memory Usage**: Triggers when memory usage > 85%
- **High Storage Usage**: Triggers when storage usage > 85%

### Security Groups

The following ports are opened for external access:
- SSH (22)
- Prometheus (9090)
- Alert Manager (9093)
- Node Exporter (9100)
- Grafana (3000)

## 🛠️ Makefile Commands

```bash
# Get current public IP
make get-ip

# Update Prometheus configuration with current IP
make update-prometheus-ip

# Update all configurations
make all

# Show current configuration
make show-config

# Clean backup files
make clean

# Show help
make help
```

## 📧 Email Notifications (Optional)

To enable email notifications, update `alertmanager/alertmanager.yml`:

```yaml
global:
  smtp_smarthost: 'your-smtp-server:587'
  smtp_from: 'alerts@yourdomain.com'
  smtp_auth_username: 'your-email@yourdomain.com'
  smtp_auth_password: 'your-app-password'

receivers:
  - name: 'web.hook'
    email_configs:
      - to: 'admin@yourdomain.com'
        subject: 'Prometheus Alert: {{ .GroupLabels.alertname }}'
        body: |
          {{ range .Alerts }}
          Alert: {{ .Annotations.summary }}
          Description: {{ .Annotations.description }}
          Severity: {{ .Labels.severity }}
          Instance: {{ .Labels.instance }}
          {{ end }}
```

## 🧹 Cleanup

To destroy the infrastructure and clean up resources:

```bash
# On your local machine
cd terraform-aws/prometheus-stack/
terraform destroy --var-file=../vars/ec2.tfvars

# Type 'yes' when prompted
```

## 🐛 Troubleshooting

### Common Issues

1. **Invalid AMI ID Error**
   ```
   Error: creating EC2 Instance: InvalidAMIID.NotFound
   ```
   **Solution**: Update the AMI ID in `ec2.tfvars` for your region.

2. **Docker Permission Denied**
   ```
   permission denied while trying to connect to the Docker daemon socket
   ```
   **Solution**: Wait for user-data script to complete, then logout and login again.

3. **Services Not Starting**
   ```bash
   # Check logs
   sudo docker-compose logs
   
   # Restart services
   sudo docker-compose down
   sudo docker-compose up -d
   ```

4. **Cannot Access Web Interfaces**
   - Verify security group rules
   - Check if services are running: `sudo docker-compose ps`
   - Ensure you're using the correct public IP

### Verify Installation

```bash
# Check Docker installation
sudo docker version

# Check Docker Compose installation
sudo docker-compose version

# Check running containers
sudo docker-compose ps

# View container logs
sudo docker-compose logs prometheus
sudo docker-compose logs grafana
```

## 📚 Additional Resources

- [Prometheus Documentation](https://prometheus.io/docs/)
- [Grafana Documentation](https://grafana.com/docs/)
- [Alert Manager Documentation](https://prometheus.io/docs/alerting/latest/alertmanager/)
- [Node Exporter Documentation](https://prometheus.io/docs/guides/node-exporter/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🎯 Learning Objectives

This project helps you learn:

- Infrastructure as Code with Terraform
- Container orchestration with Docker Compose
- Monitoring and observability concepts
- AWS EC2 and security group management
- Prometheus query language (PromQL)
- Grafana dashboard creation
- Alert management and notification

## 🔮 Next Steps

Consider enhancing this setup with:

- SSL/TLS certificates for HTTPS access
- Nginx reverse proxy for better security
- Additional exporters (MySQL, Redis, etc.)
- Custom application metrics
- Log aggregation with ELK stack
- Kubernetes deployment
- Multi-region setup for high availability

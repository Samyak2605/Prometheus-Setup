# EC2 Instance Variables
region         = "us-west-2"
ami_id         = "ami-03fd0aa14bd102718"
instance_type  = "t4g.micro"
key_name       = "your-key-name"
instance_count = 1
volume_size    = 20

# VPC Configuration
vpc_id     = "vpc-xxxxxxxxx"
subnet_ids = ["subnet-xxxxxxxxx"]

# EC2 Tags
name        = "prometheus-stack"
owner       = "devops-team"
environment = "dev"
cost_center = "devops-projects"
application = "monitoring"

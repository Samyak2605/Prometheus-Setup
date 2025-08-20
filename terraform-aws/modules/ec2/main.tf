resource "aws_instance" "prometheus" {
  count                  = var.instance_count
  ami                    = var.ami_id
  instance_type          = var.instance_type
  key_name               = var.key_name
  subnet_id              = var.subnet_ids[count.index]
  vpc_security_group_ids = [var.security_group_id]
  user_data              = file("${path.module}/user-data.sh")

  root_block_device {
    volume_type = "gp3"
    volume_size = var.volume_size
    encrypted   = true
  }

  tags = {
    Name        = "${var.name}-${count.index + 1}"
    Owner       = var.owner
    Environment = var.environment
    CostCenter  = var.cost_center
    Application = var.application
  }

  lifecycle {
    create_before_destroy = true
  }
}

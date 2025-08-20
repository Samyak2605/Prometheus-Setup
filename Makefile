# Makefile for Prometheus Stack
# This makefile helps update IP addresses in Prometheus configuration files

# Get the current public IP address
get-ip:
	@echo "Getting current public IP address..."
	@curl -s http://checkip.amazonaws.com/

# Update Prometheus configuration with current IP
update-prometheus-ip:
	@echo "Updating Prometheus configuration..."
	@PUBLIC_IP=$$(curl -s http://checkip.amazonaws.com/) && \
	sed -i.bak "s/PROMETHEUS_HOST/$$PUBLIC_IP/g" prometheus/targets.json && \
	echo "Updated targets.json with IP: $$PUBLIC_IP"

# Update Alert Manager configuration (if needed)
update-alertmanager-ip:
	@echo "Updating Alert Manager configuration..."
	@PUBLIC_IP=$$(curl -s http://checkip.amazonaws.com/) && \
	sed -i.bak "s/alertmanager:9093/$$PUBLIC_IP:9093/g" prometheus/prometheus.yml && \
	echo "Updated prometheus.yml with IP: $$PUBLIC_IP"

# Update all configuration files
all: update-prometheus-ip update-alertmanager-ip
	@echo "All configurations updated successfully!"

# Clean backup files
clean:
	@echo "Cleaning backup files..."
	@find . -name "*.bak" -type f -delete
	@echo "Backup files cleaned!"

# Show current configuration
show-config:
	@echo "Current Prometheus targets:"
	@cat prometheus/targets.json
	@echo ""
	@echo "Current Prometheus configuration:"
	@grep -A 5 -B 5 "alertmanager" prometheus/prometheus.yml

# Help target
help:
	@echo "Available targets:"
	@echo "  get-ip              - Get current public IP address"
	@echo "  update-prometheus-ip - Update IP in Prometheus targets.json"
	@echo "  update-alertmanager-ip - Update IP in Prometheus prometheus.yml"
	@echo "  all                 - Update all configuration files"
	@echo "  clean               - Remove backup files"
	@echo "  show-config         - Show current configuration"
	@echo "  help                - Show this help message"

.PHONY: get-ip update-prometheus-ip update-alertmanager-ip all clean show-config help

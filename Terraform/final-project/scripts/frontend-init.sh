#!/bin/bash
# VMSS Custom Data Script for Weather Application Frontend
# Sets up and starts the weather application using files from repository
# Enable logging
exec > /var/log/weather-app-setup.log 2>&1
echo "=== Weather App Setup Started at $(date) ==="
# Update system and install required packages
echo "Installing required packages..."
apt update -y
apt install -y git python3 python3-pip python3-venv nginx
# Clone repository and copy only weather app
echo "Cloning repository..."
cd /tmp
git clone https://lhind-devops-bootcamp:TOKEN @dev.azure.com/lhind-devops-bootcamp/lhind-devboot-04-25/_git/gloria-speci

# Copy only the weather_app folder and delete everything else
cp -r gloria-speci/Azure/weather_app /home/azureuser/
rm -rf gloria-speci
cd /home/azureuser/weather_app
# Configure NGINX
echo "Configuring NGINX..."
cp nginx.conf /etc/nginx/sites-available/weather_app
ln -sf /etc/nginx/sites-available/weather_app /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default
# Test and restart NGINX
nginx -t && systemctl restart nginx && systemctl enable nginx
# Set proper file ownership
chown -R azureuser:azureuser /home/azureuser/weather_app
# Run the application startup script
echo "Starting application using run.sh..."
chmod +x run.sh
./run.sh
# Wait and test application
sleep 10
curl -s http://127.0.0.1:5000/health && echo "Application started successfully"
curl -s http://127.0.0.1:80/health && echo "NGINX proxy working"

echo "=== Setup completed at $(date) ==="


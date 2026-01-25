#!/bin/bash
# CI/CD Deployment Script for React E-commerce App
# This script should be run in your CI/CD pipeline (GitHub Actions, Jenkins, etc.)

set -e  # Exit on any error

echo "🚀 Starting CI/CD deployment..."

# Build the React application
echo "📦 Building React application..."
cd /path/to/my-ecommerce-app  # Update this path in your CI/CD
npm ci  # Use ci for faster, reliable builds
npm run build

# Get EC2 instance IP from AWS
echo "🔍 Getting EC2 instance information..."
EC2_INSTANCE_IP=$(aws ec2 describe-instances \
  --filters "Name=tag:Name,Values=eugenekofi-server" "Name=instance-state-name,Values=running" \
  --query "Reservations[0].Instances[0].PublicIpAddress" \
  --output text --region us-west-2)

if [ "$EC2_INSTANCE_IP" = "None" ] || [ -z "$EC2_INSTANCE_IP" ]; then
  echo "❌ Could not find running EC2 instance"
  exit 1
fi

echo "✅ Found EC2 instance: $EC2_INSTANCE_IP"

# Create deployment package
echo "📦 Creating deployment package..."
cd build
tar -czf ../react-app-$(date +%Y%m%d-%H%M%S).tar.gz *
cd ..

# Deploy to EC2 using SSH
echo "🚀 Deploying to EC2..."
scp -i $SSH_KEY_PATH -o StrictHostKeyChecking=no react-app-*.tar.gz ubuntu@$EC2_INSTANCE_IP:/opt/deployment/

# Extract and deploy on EC2
ssh -i $SSH_KEY_PATH -o StrictHostKeyChecking=no ubuntu@$EC2_INSTANCE_IP << 'EOF'
  cd /opt/deployment
  
  # Backup current deployment
  if [ -d "/var/www/ecommerce/backup" ]; then
    sudo rm -rf /var/www/ecommerce/backup
  fi
  sudo mkdir -p /var/www/ecommerce/backup
  sudo cp -r /var/www/ecommerce/* /var/www/ecommerce/backup/ 2>/dev/null || true
  
  # Deploy new version
  sudo rm -rf /var/www/ecommerce/*
  tar -xzf react-app-*.tar.gz -C /var/www/ecommerce/
  sudo chown -R ubuntu:ubuntu /var/www/ecommerce
  sudo chmod -R 755 /var/www/ecommerce
  
  # Test nginx configuration
  sudo nginx -t
  if [ $? -eq 0 ]; then
    sudo systemctl reload nginx
    echo "✅ Deployment successful"
  else
    echo "❌ Nginx configuration error, rolling back"
    sudo rm -rf /var/www/ecommerce/*
    sudo cp -r /var/www/ecommerce/backup/* /var/www/ecommerce/ 2>/dev/null || true
    exit 1
  fi
  
  # Cleanup
  rm -f react-app-*.tar.gz
EOF

echo "✅ CI/CD deployment completed successfully!"
echo "🌐 Application available at: https://eugenekofi.online"
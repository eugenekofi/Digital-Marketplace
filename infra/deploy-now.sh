#!/bin/bash
# Direct deployment script for React app to EC2

echo "🚀 Building and deploying React app to EC2..."

# Build the React app locally
cd "c:/Users/Eugene/Desktop/SOC2 Project/Digital-Marketplace/my-ecommerce-app"
npm install
npm run build

# Get EC2 instance IP
EC2_IP=$(aws ec2 describe-instances \
  --filters "Name=tag:Name,Values=eugenekofi-server" "Name=instance-state-name,Values=running" \
  --query "Reservations[0].Instances[0].PublicIpAddress" \
  --output text --region us-west-2)

echo "✅ Found EC2 instance: $EC2_IP"

# Create deployment package
cd build
tar -czf ../react-app.tar.gz *
cd ..

# Upload to S3
aws s3 cp react-app.tar.gz s3://pk203500-bucket/deployments/

# Get instance ID
INSTANCE_ID=$(aws ec2 describe-instances \
  --filters "Name=tag:Name,Values=eugenekofi-server" "Name=instance-state-name,Values=running" \
  --query "Reservations[0].Instances[0].InstanceId" \
  --output text --region us-west-2)

# Deploy via SSM
aws ssm send-command \
  --instance-ids $INSTANCE_ID \
  --document-name "AWS-RunShellScript" \
  --parameters 'commands=[
    "cd /opt/deployment",
    "aws s3 cp s3://pk203500-bucket/deployments/react-app.tar.gz .",
    "sudo mkdir -p /var/www/ecommerce",
    "sudo rm -rf /var/www/ecommerce/*",
    "sudo tar -xzf react-app.tar.gz -C /var/www/ecommerce/",
    "sudo chown -R ubuntu:ubuntu /var/www/ecommerce",
    "sudo chmod -R 755 /var/www/ecommerce",
    "ls -la /var/www/ecommerce/",
    "sudo systemctl reload nginx"
  ]' \
  --region us-west-2

echo "✅ Deployment complete!"
echo "🌐 Visit: https://eugenekofi.online"
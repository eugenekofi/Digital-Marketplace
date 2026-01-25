#!/bin/bash
# Update system
sudo apt-get update -y
sudo apt-get upgrade -y

# Install nginx, Node.js, and deployment tools
sudo apt-get install -y nginx nodejs npm git unzip awscli

# Install AWS CLI v2
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install

# Start nginx
sudo systemctl start nginx
sudo systemctl enable nginx

# Create app directory with proper permissions
sudo mkdir -p /var/www/ecommerce
sudo chown -R ubuntu:ubuntu /var/www/ecommerce
sudo chmod -R 755 /var/www/ecommerce

# Configure nginx for React SPA
sudo tee /etc/nginx/sites-available/ecommerce > /dev/null <<EOF
server {
    listen 80;
    server_name _;
    root /var/www/ecommerce;
    index index.html;
    
    # Handle React Router
    location / {
        try_files \$uri \$uri/ /index.html;
    }
    
    # Cache static assets
    location ~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }
    
    # Security headers
    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
    add_header Referrer-Policy "no-referrer-when-downgrade" always;
}
EOF

# Enable site
sudo ln -sf /etc/nginx/sites-available/ecommerce /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default
sudo systemctl reload nginx

# Create deployment directory for CI/CD
sudo mkdir -p /opt/deployment
sudo chown -R ubuntu:ubuntu /opt/deployment

# Install and start SSM agent (for keyless deployment)
sudo snap install amazon-ssm-agent --classic
sudo systemctl enable snap.amazon-ssm-agent.amazon-ssm-agent.service
sudo systemctl start snap.amazon-ssm-agent.amazon-ssm-agent.service

# Placeholder until CI/CD deploys
echo "<h1>Ready for CI/CD Deployment</h1><p>React app will be deployed here via CI/CD pipeline using SSM</p>" | sudo tee /var/www/ecommerce/index.html
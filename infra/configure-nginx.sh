#!/bin/bash
# Configure nginx for React app
sudo mkdir -p /var/www/ecommerce
sudo chown -R ubuntu:ubuntu /var/www/ecommerce
sudo chmod -R 755 /var/www/ecommerce

# Create nginx config
sudo tee /etc/nginx/sites-available/ecommerce > /dev/null <<EOF
server {
    listen 80;
    server_name _;
    root /var/www/ecommerce;
    index index.html;
    
    location / {
        try_files \$uri \$uri/ /index.html;
    }
}
EOF

# Enable site and disable default
sudo ln -sf /etc/nginx/sites-available/ecommerce /etc/nginx/sites-enabled/
sudo rm -f /etc/nginx/sites-enabled/default

# Create placeholder
echo "<h1>Ready for React App Deployment</h1>" | sudo tee /var/www/ecommerce/index.html

# Reload nginx
sudo systemctl reload nginx
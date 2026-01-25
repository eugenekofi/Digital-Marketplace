#!/bin/bash
# Fix nginx 403 error by creating index.html
sudo mkdir -p /var/www/ecommerce
sudo chown -R ubuntu:ubuntu /var/www/ecommerce
echo "<h1>Ready for CI/CD Deployment</h1><p>React app will be deployed here via CI/CD pipeline using SSM</p>" | sudo tee /var/www/ecommerce/index.html
sudo chmod 644 /var/www/ecommerce/index.html
sudo systemctl reload nginx
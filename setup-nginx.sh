#!/bin/bash

# Update system packages
dnf update -y

# Install Nginx web server
dnf install nginx -y

# Start and enable Nginx service
systemctl start nginx
systemctl enable nginx

# Create a custom HTML welcome page
echo "<h1>AWS Custom VPC & EC2 Nginx Deployment Successful!</h1>" > /usr/share/nginx/html/index.html

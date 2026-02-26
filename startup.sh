#!/bin/bash
apt update
apt install -y apache2
echo "Autoscaled VM via Terraform" > /var/www/html/index.html
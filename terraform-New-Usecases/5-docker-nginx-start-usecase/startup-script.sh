#! /bin/bash
         # Update package index
              sudo apt-get update
              # Install Docker
              sudo apt-get install -y docker.io
              # Start Docker service
              sudo systemctl start docker
              sudo systemctl enable docker
              # Install Nginx
              sudo apt-get install -y nginx
              # Start Nginx service
              sudo systemctl start nginx
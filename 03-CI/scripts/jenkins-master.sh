#!/bin/bash

###############################################
# Author: ROYAL REDDY
# Version: V1
# Purpose: installation of
    # Java , Jenkins
################################################

# java install 
sudo apt update
sudo apt install fontconfig openjdk-21-jre -y
java -version


# jenkins install
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update
sudo apt install jenkins -y

sudo systemctl enable jenkins
sudo systemctl start jenkins

sudo apt install nginx -y 
sudo systemctl enable nginx
sudo systemctl start nginx


sudo vi /etc/nginx/conf.d/jenkins.conf

server {
    listen 80;
    server_name jenkins.logistics.com;

    location / {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}


sudo systemctl restart nginx

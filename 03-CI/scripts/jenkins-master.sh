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

sudo apt install nginx -y   # Amazon Linux
sudo systemctl enable nginx
sudo systemctl start nginx
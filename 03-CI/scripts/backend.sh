#!/bin/bash

###############################################
# Author: ROYAL REDDY
# Version: V1
# Purpose: installation of
    # testing
################################################
 sudo apt install openjdk-21-jdk -y


# wget https://archive.apache.org/dist/maven/maven-3/3.9.8/binaries/apache-maven-3.9.8-bin.tar.gz
# tar xvf apache-maven-3.9.8-bin.tar.gz
# sudo mv apache-maven-3.9.8 /opt/
# export PATH=$PATH:/opt/apache-maven-3.9.8/bin


 wget https://archive.apache.org/dist/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.tar.gz
tar xvf apache-maven-3.9.9-bin.tar.gz
sudo mv apache-maven-3.9.9 /opt/
export PATH=$PATH:/opt/apache-maven-3.9.9/bin
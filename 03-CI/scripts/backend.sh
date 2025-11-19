#!/bin/bash

###############################################
# Author: ROYAL REDDY
# Version: V1
# Purpose: installation of
    # testing
################################################
sudo apt update
sudo apt install fontconfig openjdk-21-jre -y
java -version


 wget https://archive.apache.org/dist/maven/maven-3/3.9.8/binaries/apache-maven-3.9.8-bin.tar.gz
tar xvf apache-maven-3.9.8-bin.tar.gz
sudo mv apache-maven-3.9.8 /opt/
export PATH=$PATH:/opt/apache-maven-3.9.8/bin


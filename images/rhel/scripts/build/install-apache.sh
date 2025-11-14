#!/bin/bash -e
################################################################################
##  File:  install-apache.sh
##  Desc:  Install Apache HTTP Server
################################################################################

# Install Apache
dnf install -y httpd

# Disable httpd.service
systemctl is-active --quiet httpd.service && systemctl stop httpd.service
systemctl disable httpd.service

invoke_tests "WebServers" "Apache"

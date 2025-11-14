#!/bin/bash -e
################################################################################
##  File:  install-mysql.sh
##  Desc:  Install MySQL Client
################################################################################

# Source the helpers for use with the script
source $HELPER_SCRIPTS/os.sh

export ACCEPT_EULA=Y

# Install MySQL Client
dnf install -y mysql

# Install MySQL Server
dnf install -y mysql-server

# Install MySQL Dev tools
dnf install -y mysql-devel

# Disable mysql.service
systemctl is-active --quiet mysql.service && systemctl stop mysql.service
systemctl disable mysql.service

invoke_tests "Databases" "MySQL"

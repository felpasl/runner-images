#!/bin/bash -e
################################################################################
##  File:  install-ms-repos-rhel.sh
##  Desc:  Install official Microsoft package repos for RHEL
################################################################################

# Install Microsoft repository for RHEL
curl -sSL https://packages.microsoft.com/config/rhel/$(rpm -E %{rhel}).0/prod.repo | tee /etc/yum.repos.d/microsoft.repo

# Update
dnf update -y

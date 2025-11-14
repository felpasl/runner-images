#!/bin/bash -e
################################################################################
##  File:  configure-dnf.sh
##  Desc:  Configure dnf for RHEL.
################################################################################

# Enable retry logic for dnf
echo "retries=10" >> /etc/dnf/dnf.conf

# Configure dnf to always assume Y
echo "assumeyes=True" >> /etc/dnf/dnf.conf

# Update package list
dnf check-update || true

# Install jq if not present
dnf install -y jq

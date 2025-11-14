#!/bin/bash -e
################################################################################
##  File:  install-postgresql.sh
##  Desc:  Install PostgreSQL
################################################################################

# Source the helpers
source $HELPER_SCRIPTS/os.sh
source $HELPER_SCRIPTS/install.sh

# Fetch PostgreSQL version to install from the toolset
toolset_version=$(get_toolset_value '.postgresql.version')

# Install PostgreSQL
echo "Install PostgreSQL"
dnf install -y postgresql$toolset_version postgresql$toolset_version-server

echo "Install libpq-devel"
dnf install -y libpq-devel

# Disable postgresql.service
systemctl is-active --quiet postgresql.service && systemctl stop postgresql.service
systemctl disable postgresql.service

invoke_tests "Databases" "PostgreSQL"

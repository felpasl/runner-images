#!/bin/bash -e
################################################################################
##  File:  install-mono.sh
##  Desc:  Install Mono
################################################################################

# Source the helpers for use with the script
source $HELPER_SCRIPTS/os.sh

# Install Mono repo for RHEL
rpm --import "https://keyserver.ubuntu.com/pks/lookup?op=get&search=0x3FA7E0328081BFF6A14DA29AA6A19B38D3D831EF"
dnf config-manager --add-repo https://download.mono-project.com/repo/centos/

# Install Mono
dnf install -y mono-complete nuget

invoke_tests "Tools" "Mono"

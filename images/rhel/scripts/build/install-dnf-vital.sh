#!/bin/bash -e
################################################################################
##  File:  install-dnf-vital.sh
##  Desc:  Install vital command line utilities for RHEL
################################################################################

# Source the helpers for use with the script
source $HELPER_SCRIPTS/install.sh

vital_packages=$(get_toolset_value .dnf.vital_packages[])
dnf install -y $vital_packages

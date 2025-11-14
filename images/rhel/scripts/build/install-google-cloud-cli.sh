#!/bin/bash -e
################################################################################
##  File:  install-google-cloud-cli.sh
##  Desc:  Install the Google Cloud CLI
################################################################################

REPO_URL="https://packages.cloud.google.com/yum/repos/cloud-sdk-el8-x86_64"

# Install the Google Cloud CLI
dnf install -y google-cloud-cli

# add repo to the dnf-sources.txt
echo "google-cloud-sdk $REPO_URL" >> $HELPER_SCRIPTS/dnf-sources.txt

invoke_tests "CLI.Tools" "Google Cloud CLI"

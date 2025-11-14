#!/bin/bash -e
################################################################################
##  File:  install-git-lfs.sh
##  Desc:  Install Git-lfs
################################################################################

# Source the helpers for use with the script
source $HELPER_SCRIPTS/install.sh

GIT_LFS_REPO="https://packagecloud.io/install/repositories/github/git-lfs"

# Install git-lfs
curl -fsSL $GIT_LFS_REPO/script.rpm.sh | bash
dnf install -y git-lfs

# Remove source repo's
rm /etc/yum.repos.d/github_git-lfs.repo

# Document dnf source repo's
echo "git-lfs $GIT_LFS_REPO" >> $HELPER_SCRIPTS/dnf-sources.txt

invoke_tests "Tools" "Git-lfs"

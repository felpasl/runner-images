#!/bin/bash -e
################################################################################
##  File:  install-microsoft-edge.sh
##  Desc:  Install Microsoft Edge and WebDriver on RHEL
################################################################################

# Source the helpers for use with the script
source $HELPER_SCRIPTS/install.sh
source $HELPER_SCRIPTS/etc-environment.sh

REPO_URL="https://packages.microsoft.com/yumrepos/edge"
GPG_KEY="/etc/pki/rpm-gpg/RPM-GPG-KEY-MICROSOFT-EDGE"
REPO_PATH="/etc/yum.repos.d/microsoft-edge.repo"

# Add Microsoft Edge repository
cat <<EOF > $REPO_PATH
[MicrosoftEdge]
name=Microsoft Edge
baseurl=$REPO_URL
enabled=1
gpgcheck=1
gpgkey=https://packages.microsoft.com/keys/microsoft.asc
EOF

dnf makecache
dnf install -y microsoft-edge-stable

rm $REPO_PATH

echo "microsoft-edge $REPO_URL" >> $HELPER_SCRIPTS/dnf-sources.txt

# Install Microsoft Edge Webdriver

EDGEDRIVER_DIR="/usr/local/share/edge_driver"
edgedriver_bin="$EDGEDRIVER_DIR/msedgedriver"

mkdir -p $EDGEDRIVER_DIR

edge_version=$(microsoft-edge --version | cut -d' ' -f 3)
edge_version_major=$(echo $edge_version | cut -d'.' -f 1)

edgedriver_version_url="https://msedgedriver.microsoft.com/LATEST_RELEASE_${edge_version_major}_LINUX"
# Convert a resulting file to normal UTF-8
edgedriver_latest_version=$(curl -fsSL "$edgedriver_version_url" | iconv -f utf-16 -t utf-8 | tr -d '\r')

edgedriver_url="https://msedgedriver.microsoft.com/${edgedriver_latest_version}/edgedriver_linux64.zip"
edgedriver_archive_path=$(download_with_retry "$edgedriver_url")

unzip -qq "$edgedriver_archive_path" -d "$EDGEDRIVER_DIR"
chmod +x $edgedriver_bin
ln -s $edgedriver_bin /usr/bin

set_etc_environment_variable "EDGEWEBDRIVER" "${EDGEDRIVER_DIR}"

invoke_tests "Browsers" "Edge"

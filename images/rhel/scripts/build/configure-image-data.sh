#!/bin/bash -e
################################################################################
##  File:  configure-image-data.sh
##  Desc:  Create a file with image data and documentation links
################################################################################

imagedata_file=$IMAGEDATA_FILE
image_version=$IMAGE_VERSION
image_version_major=${image_version/.*/}
image_version_minor=$(echo $image_version | cut -d "." -f 2)
os_name=$(cat /etc/os-release | grep PRETTY_NAME | cut -d'"' -f2)
os_version=$(cat /etc/os-release | grep VERSION_ID | cut -d'"' -f2)
image_label="rhel-${os_version}"
version_major=${os_version/.*/}
version_wo_dot=${os_version/./}
github_url="https://github.com/actions/runner-images/blob"

software_url="${github_url}/rhel${version_major}/${image_version_major}.${image_version_minor}/images/rhel/RHEL${version_major}-Readme.md"
releaseUrl="https://github.com/actions/runner-images/releases/tag/rhel${version_major}%2F${image_version_major}.${image_version_minor}"

cat <<EOF > $imagedata_file
[
  {
    "group": "Operating System",
    "detail": "${os_name}"
  },
  {
    "group": "Runner Image",
    "detail": "Image: ${image_label}\nVersion: ${image_version}\nIncluded Software: ${software_url}\nImage Release: ${releaseUrl}"
  }
]
EOF

#!/bin/bash -e
################################################################################
##  File:  install-heroku.sh
##  Desc:  Install Heroku CLI. Based on instructions found here: https://devcenter.heroku.com/articles/heroku-cli
################################################################################

# Install Heroku CLI via tarball
HEROKU_CLI_URL="https://cli-assets.heroku.com/heroku-linux-x64.tar.gz"
curl -fsSL $HEROKU_CLI_URL | tar -xzC /usr/local/lib
ln -s /usr/local/lib/heroku/bin/heroku /usr/local/bin/heroku

invoke_tests "Tools" "Heroku"

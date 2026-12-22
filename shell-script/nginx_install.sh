#!/bin/bash

set -euo pipefail
set -x

if [ $# -ne 3 ];
then
echo "enter 3 site name with spaces"
exit 1
fi

SITE_ONE=$1
SITE_TWO=$2
SITE_THREE=$3

port=$(ss -Htuln 'sport = :80')
echo $port

if [ -z "$port" ] && [ -z "$(which nginx)" ];
then
echo "Nginx is not installed"
sudo apt-get install nginx -y

if [ $? -ne 0 ];
then
echo "nginx installation failed"
fi

else
echo "Nginx is installed"

if [ -L /etc/nginx/conf.d/http.conf ];
then
echo "link exist"
else
sudo ln -s ~/nexverse/nginx/conf.d/http.conf /etc/nginx/conf.d/http.conf
sudo ln -s ~/nexverse/nginx/sites-available/v-hosts /etc/nginx/sites-available/v-hosts
sudo ln -s /etc/nginx/sites-available/v-hosts /etc/nginx/sites-enabled/v-hosts

sudo systemctl reload nginx
curl -I $SITE_ONE
curl -I $SITE_TWO
curl -I $SITE_THREE
fi

fi


#!/bin/bash

set -euo pipefail
set -x

sudo apt-get update
  
sudo apt-get install nginx
    
sudo apt-get install postgresql
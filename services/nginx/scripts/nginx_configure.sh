#!/bin/bash

Site_one=$1
Site_two=$2
Site_three=$3


if [ -n "$port" ] && [ -z "$(command -v nginx)" ];
then
    echo "Nginx is not installed"

    sudo apt-get install nginx -y

    if [ $? -ne 0 ]; then
        echo "Installation failed"
    else
        echo "Installation successful"
    fi

else
    echo "Nginx is installed"

    if [ -L /etc/nginx/conf.d/http.conf ]; then
        echo "The link exists"
    else
       
		sudo ln -s ~/devops-project-code/nginx/conf.d/http.conf  /etc/nginx/conf.d/http.conf
        sudo ln -s ~/devops-project-code/nginx/sites-available/v-hosts  /etc/nginx/sites-available/v-hosts
        sudo ln -s  /etc/nginx/sites-available/  /etc/nginx/sites-enabled/v-hosts
        		 echo "The link created"
                
                sudo systemctl reload nginx
                curl -I 
    fi
fi
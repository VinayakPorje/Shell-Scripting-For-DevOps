#!/bin/bash

#code clone
code_clone(){
        echo "Cloning the Django app ..."
        git clone https://github.com/LondheShubham153/django-notes-app.git
}

install_requirements(){
        echo "Installing dependencies"
        sudo apt-get update -y
        sudo apt-get install docker.io nginx -y
}

required_restart(){
        sudo chown $USER /var/run/docker.sock
        sudo systemctl enable docker
        sudo systemctl enable nginx
        sudo systemctl restart docker
}

deploy(){
    echo "******* DEPLOYMENT STARTED ******"
    cd django-notes-app || exit   # ✅ added this line
    docker build -t notes-app .
    docker run -d -p 8000:8000  notes-app:latest
}

echo "******* DEPLOYMENT STARTED ******"

if ! code_clone; then
        echo "The code directory already exists"
	
fi

if ! install_requirements; then
        echo "Installation failed"
        exit 1
fi

if ! required_restart; then
        echo "System fault is there"
        exit 1
fi

deploy

echo "************ DONE **********"

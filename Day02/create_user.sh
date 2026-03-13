#!/bin/bash


read -p "enter username:" username

echo "You enter : $username"

sudo useradd -m $username

echo "New user added successfully"

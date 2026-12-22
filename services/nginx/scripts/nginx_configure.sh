#!/bin/bash

port=$(ss -Htuln 'sport =:80')
echo $port

if [ -z "$port"];
then 
echo "Nginx is not Installed"
fi

if [ -z "$port"] && ;
then 
echo "Nginx is not Installed"
fi
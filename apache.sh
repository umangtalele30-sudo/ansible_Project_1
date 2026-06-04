#!/bin/bash
yum update -y
yum install httpd git -y
systemctl start httpd
systemctl enable httpd
rm -rvf /var/www/html/*
git clone https://github.com/s-cart/s-cart.git
cp -rvf s-cart/* /var/www/html/

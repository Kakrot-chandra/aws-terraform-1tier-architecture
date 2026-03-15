#!/bin/bash

sudo dnf update -y
sudo dnf install httpd php php-mysqlnd mariadb105-server -y

systemctl start httpd
systemctl enable httpd

systemctl start mariadb
systemctl enable mariadb

cat <<EOF > /var/www/html/index.php
<?php
echo "Terraform AWS 1-Tier Architecture Working";
?>
EOF
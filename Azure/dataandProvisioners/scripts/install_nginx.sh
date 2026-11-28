set -e
echo "cloud init status"
sudo cloud-init status --wait > /dev/null || true
sudo apt-get update -y
sudo apt-get install nginx -y
sudo mv /tmp/index.html  /var/www/html/index.html
# chown www-data:www-data /var/www/html/index.html
sudo systemctl enable nginx
sudo systemctl restart nginx
echo "Done"
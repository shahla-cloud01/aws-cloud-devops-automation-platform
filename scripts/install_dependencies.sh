
#!/bin/bash

set -e

echo "Installing Apache web server..."

if ! command -v httpd >/dev/null 2>&1; then
    dnf install -y httpd
else
    echo "Apache is already installed."
fi

mkdir -p /var/www/cloudops

echo "Apache installation completed successfully."


#!/bin/bash

set -e

echo "Starting Apache web server..."

systemctl enable httpd
systemctl restart httpd

if systemctl is-active --quiet httpd; then
    echo "Apache started successfully."
else
    echo "Apache failed to start."
    exit 1
fi

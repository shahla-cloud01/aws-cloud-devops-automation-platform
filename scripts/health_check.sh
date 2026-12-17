
#!/bin/bash

echo "Checking Apache web server health..."

if systemctl is-active --quiet httpd; then
    echo "Apache service is running."
else
    echo "Apache service is not running."
    exit 1
fi

if curl -f http://localhost/ > /dev/null 2>&1; then
    echo "Website health check successful."
else
    echo "Website health check failed."
    exit 1
fi

echo "CloudOps deployment validation completed successfully."
exit 0

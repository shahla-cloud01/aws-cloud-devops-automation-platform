
#!/bin/bash

echo "Stopping Apache web server..."

if systemctl is-active --quiet httpd; then
    systemctl stop httpd
    echo "Apache stopped successfully."
else
    echo "Apache is already stopped."
fi

exit 0

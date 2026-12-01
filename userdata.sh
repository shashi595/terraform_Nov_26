#!/bin/bash
set -e

# Install NGINX on Debian/Ubuntu or Amazon Linux/CentOS
if command -v apt-get >/dev/null 2>&1; then
  apt-get update
  apt-get install -y nginx
else
  yum update -y
  yum install -y nginx
fi

# Write sample index.html
cat > /var/www/html/index.html <<'EOF'
<!doctype html>
<html>
  <head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>Sample EC2 Web App</title>
    <style>body{font-family:Arial,Helvetica,sans-serif;margin:40px}</style>
  </head>
  <body>
    <h1>Sample EC2 Web App</h1>
    <p>Deployed via user-data on <strong>$(hostname)</strong></p>
    <p>Time: $(date -u +"%Y-%m-%dT%H:%M:%SZ")</p>
  </body>
</html>
EOF

systemctl enable nginx || true
systemctl restart nginx || systemctl start nginx || true

exit 0

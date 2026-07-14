#!/usr/bin/env bash
# EC2 user data: installs Nginx and serves a page with this instance's private IP.
set -e
dnf install -y nginx

LOCAL_IP="$(hostname -I | awk '{print $1}')"

cat > /usr/share/nginx/html/index.html <<EOF
<!doctype html>
<html lang="en">
  <head><meta charset="utf-8"><title>Hello</title></head>
  <body>
    <h1>Hello</h1>
    <p>Local IP: ${LOCAL_IP}</p>
  </body>
</html>
EOF

systemctl enable --now nginx

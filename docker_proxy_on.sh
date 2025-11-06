#!/bin/bash

# Tạo thư mục nếu chưa có
sudo mkdir -p /etc/systemd/system/docker.service.d

# Ghi file proxy.conf
sudo tee /etc/systemd/system/docker.service.d/proxy.conf > /dev/null <<EOF
[Service]
Environment="HTTP_PROXY=http://10.61.11.42:3128"
Environment="HTTPS_PROXY=http://10.61.11.42:3128"
Environment="NO_PROXY=localhost,127.0.0.1"
EOF

# Reload daemon và khởi động lại Docker
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart docker

echo "✅ Docker proxy đã bật."

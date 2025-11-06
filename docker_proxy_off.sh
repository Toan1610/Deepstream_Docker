#!/bin/bash

# Xóa file proxy.conf nếu tồn tại
sudo rm -f /etc/systemd/system/docker.service.d/proxy.conf

# Reload daemon và khởi động lại Docker
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl restart docker

echo "✅ Docker proxy đã tắt."

#!/bin/bash
# Lo corre la EC2 al arrancar (user data). Mismos pasos que la guia del TP
# mas el cliente de postgres para hacer el restore en RDS.
dnf update -y
dnf install -y git docker postgresql16
systemctl enable --now docker
usermod -aG docker ec2-user

mkdir -p /usr/local/lib/docker/cli-plugins
curl -SL https://github.com/docker/compose/releases/latest/download/docker-compose-linux-x86_64 \
  -o /usr/local/lib/docker/cli-plugins/docker-compose
chmod +x /usr/local/lib/docker/cli-plugins/docker-compose

# 1 GB de swap por las dudas, Metabase usa mucha memoria
dd if=/dev/zero of=/swapfile bs=1M count=1024
chmod 600 /swapfile
mkswap /swapfile
swapon /swapfile
echo '/swapfile swap swap defaults 0 0' >> /etc/fstab

cd /home/ec2-user
git clone https://github.com/nicodcr/healthcost-analytics.git
chown -R ec2-user:ec2-user healthcost-analytics

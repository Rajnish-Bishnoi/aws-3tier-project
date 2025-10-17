#!/bin/bash
# Runs as root
# Update and install Node.js (Node 18 LTS example) and Git
yum update -y
curl -fsSL https://rpm.nodesource.com/setup_18.x | bash -
yum install -y nodejs git


# Create app directory and files (if you prefer, push code from a Git repo instead)
mkdir -p /home/ec2-user/myapp
chown ec2-user:ec2-user /home/ec2-user/myapp


cat > /home/ec2-user/myapp/app.js <<'APPJS'
// placeholder — replace by your app or use git clone in userdata instead
APPJS


# If you have a git repo, clone it instead
# cd /home/ec2-user && git clone https://github.com/youruser/yourrepo.git myapp


# install and start the app using a systemd service
cat > /etc/systemd/system/myapp.service <<'SERVICE'
[Unit]
Description=MyApp Node Service
After=network.target


[Service]
User=ec2-user
WorkingDirectory=/home/ec2-user/myapp
ExecStart=/usr/bin/node /home/ec2-user/myapp/app.js
Restart=always
Environment=DB_HOST=myapp-db.c9aykwcm6x0i.ap-south-1.rds.amazonaws.com
Environment=DB_USER=admin
Environment=DB_PASS=admin123
Environment=DB_NAME=myappdb


[Install]
WantedBy=multi-user.target
SERVICE


systemctl daemon-reload
systemctl enable myapp
systemctl start myapp

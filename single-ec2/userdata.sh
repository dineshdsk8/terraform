#!/bin/bash
set -e

# Update the package index and install necessary packages
apt-get update -y

# Install Git
apt-get install -y git

# Install Python3 and pip
apt-get install -y python3 python3-pip python3-venv

# Install Node.js
curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt-get install -y nodejs

#Clone the repository
git clone https://github.com/dineshdsk8/flask-terraform.git

cd flask-terraform/backend

python3 -m venv venv
source venv/bin/activate

pip install --upgrade pip
pip install -r requirements.txt

cat >/etc/systemd/system/flask.service <<EOF
[Unit]
Description=Flask Backend
After=network.target

[Service]
User=root
WorkingDirectory=/home/ubuntu/flask-terraform/backend
Environment="PATH=/home/ubuntu/flask-terraform/backend/venv/bin"
ExecStart=/home/ubuntu/flask-terraform/backend/venv/bin/python app.py
Restart=always

[Install]
WantedBy=multi-user.target
EOF

cd /home/ubuntu/flask-terraform/frontend

npm install

cat >/etc/systemd/system/express.service <<EOF
[Unit]
Description=Express Frontend
After=network.target

[Service]
User=root
WorkingDirectory=/home/ubuntu/flask-terraform/frontend
ExecStart=/usr/bin/node /home/ubuntu/flask-terraform/frontend/app.js
Restart=always

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload

systemctl enable flask
systemctl start flask

systemctl enable express
systemctl start express
#!/bin/bash

apt update -y
apt install -y python3 python3-pip python3-venv

mkdir -p /home/ubuntu/flaskapp
cd /home/ubuntu/flaskapp

python3 -m venv venv

cat <<EOF > app.py
from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return {"message": "Flask Backend is running!"}

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
EOF

./venv/bin/pip install flask

nohup ./venv/bin/python app.py > flask.log 2>&1 &
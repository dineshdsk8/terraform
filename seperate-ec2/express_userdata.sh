#!/bin/bash

apt-get update -y

curl -fsSL https://deb.nodesource.com/setup_18.x | bash -
apt-get install -y nodejs

mkdir -p /opt/express-app
cd /opt/express-app

cat <<EOF > package.json
{
  "name": "express-app",
  "version": "1.0.0",
  "main": "app.js"
}
EOF

npm install express axios

cat <<EOF > app.js
const express = require('express');
const axios = require('axios');

const app = express();

const backendUrl = 'http://${backend_ip}:5000';

app.get('/', async (req, res) => {
    try {
        const response = await axios.get(backendUrl);

        res.send(
            '<h1>Express Frontend Running</h1>' +
            '<h3>Backend Response:</h3>' +
            '<pre>' +
            JSON.stringify(response.data, null, 2) +
            '</pre>'
        );
    } catch (err) {
        res.status(500).send(
            'Unable to connect backend: ' + err.message
        );
    }
});

app.listen(3000, '0.0.0.0', () => {
    console.log('Frontend running on port 3000');
});
EOF

nohup node app.js > /opt/express-app/express.log 2>&1 &
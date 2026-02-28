#!/bin/bash

curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

mkdir -p /opt/app
cd /opt/app

npm init -y
npm install @google-cloud/storage express

cat <<EOF > app.js
const express = require('express');
const { Storage } = require('@google-cloud/storage');
const app = express();
const storage = new Storage();

app.get('/test', async (req, res) => {
    let bucketErrInfo = "";
    const BUCKET_NAME = 'test-vcc-bucket';
    let fileList = [];
    const bucket = storage.bucket(BUCKET_NAME);
    const [files] = await bucket.getFiles(); 
    
    fileList = files.length > 0 
        ? files.map(f => f.name).join('')
        : [];
    try {
        const file = bucket.file('test.txt');
        await file.save(\`Test file created at: \${new Date()}\`);
    } catch (err) {
        bucketErrInfo = \`IAM Error: Could not access storage. Reason: \${err.message}\`;
    }

   res.json({
            status: "Success",
            hostname: require('os').hostname(),
            bucketErrInfo
        });
});

app.listen(80, () => console.log('Server running on port 80'));
EOF

sudo nohup node app.js &

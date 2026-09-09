#!/bin/bash

set -e

exec > >(tee /var/log/technova-user-data.log | logger -t technova-user-data -s 2>/dev/console) 2>&1

echo "=== TECHNOVA USER DATA ==="

dnf update -y

echo "=== Instalando Node.js 18 ==="

curl -fsSL https://rpm.nodesource.com/setup_18.x | bash -
dnf install -y nodejs

echo "=== Instalando Git ==="

dnf install -y git

echo "=== Versoes instaladas ==="

node --version
npm --version
git --version

echo "=== Criando API TechNova ==="

mkdir -p /opt/technova-api

cd /opt/technova-api

cat > package.json <<'EOF'
{
  "name": "technova-api",
  "version": "1.0.0",
  "description": "API TechNova - Aula 04",
  "main": "server.js",
  "scripts": {
    "start": "node server.js"
  },
  "dependencies": {
    "express": "^4.21.2"
  }
}
EOF

cat > server.js <<'EOF'
const express = require("express");

const app = express();

const PORT = 3000;

app.use(express.json());

app.get("/", (req, res) => {
  res.json({
    message: "TechNova API funcionando!",
    project: "Aula 04 - Terraform VPC + EC2 Multi-AZ",
    status: "online"
  });
});

app.get("/health", (req, res) => {
  res.json({
    status: "healthy"
  });
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`TechNova API rodando na porta ${PORT}`);
});
EOF

echo "=== Instalando dependencias ==="

npm install

echo "=== Criando servico systemd ==="

cat > /etc/systemd/system/technova-api.service <<'EOF'
[Unit]
Description=TechNova API
After=network.target

[Service]
Type=simple
WorkingDirectory=/opt/technova-api
ExecStart=/usr/bin/node /opt/technova-api/server.js
Restart=always
RestartSec=5
User=root
Environment=NODE_ENV=production
Environment=PORT=3000

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload

systemctl enable technova-api

systemctl start technova-api

echo "=== Verificando API ==="

sleep 5

curl -f http://localhost:3000/

curl -f http://localhost:3000/health

echo "=== TECHNOVA API INSTALADA COM SUCESSO ==="

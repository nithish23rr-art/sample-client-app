# Production Deployment Guide: sample-client-app

## Target Infrastructure
- **Cloud Platform:** AWS EC2 (Debian 12 / Ubuntu 24.04 LTS)
- **Domain Name:** `app.example.com`
-**(Replace with client's actual domain)**
- **Architecture:** Zero-Trust Containerized Stack with Nginx SSL Termination & Automated Monitoring

---

## 1. Prerequisites & Initial Machine Setup
1. run locally
```bash
   export AWS_PROFILE=Client1
   aws sts get-caller-indetity
```   

2. Provision EC2 instance using Terraform:
   ```bash
     cd terraform
     terraform init
     terraform apply 
     terraform plan
     cd ..
   ```
3. Run Ansible playbook to prepare the node:
   ```bash
   cd ansible
   ansible-playbook -i inventory.ini playbook.yml
   ```

---
## 2. run on EC2
1. ssh -i ~/deployer-key.pem ubuntu@15.207.46.69 
2. cd /opt/sampel-client-app
nano .env

## 3. Environment Configuration
Create `/opt/sample-client-app/.env` on the EC2 instance using template:
```bash
cp .env.example .env
# Edit .env with strong production credentials
```

---

## 3. SSL Certificate Setup (Let's Encrypt / Certbot)
To issue SSL certificates for `app.example.com`:
```bash
sudo certbot certonly --webroot -w /var/www/certbot -d app.example.com --email admin@example.com --agree-tos --non-interactive
```

---

## 4. Zero-Downtime Application Deployment
Execute the automated deployment script:
```bash
chmod +x scripts/*.sh
./scripts/deploy.sh
```

---

## 5. Continuous Deployment Integration
Configure GitHub Actions secrets:
- `EC2_HOST`: Target server IP or domain.
- `EC2_SSH_KEY`: Private SSH key for user `ubuntu`.

Every push to `main` executes linting, Trivy vulnerability checks, build verification, and zero-downtime deployment.

<!-- Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release) -->

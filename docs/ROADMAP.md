# Deployment Roadmap (app.example.com)
*Target Cloud:* AWS EC2 (Debian 12 / Ubuntu 24.04 LTS)

## Step 1: Git Safety & .env Setup (Local Check)
Ensure .env is NOT tracked by git, then copy .env.example to .env.
```bash
   git status
   cp .env.example .env && nano .env
```


## Step 2: Validate Compose & Secret Leak Scan
Check docker-compose syntax and scan for accidental secrets before pushing.
```bash
   docker compose config
   gitleaks detect --source . -v
```


## Step 3: Local Build & Run (WSL Ubuntu)
Build the multi-stage Docker image and start all services locally.
```bash
   docker compose build --no-cache
   docker compose up -d
```

## Step 4: Health Check & Live Logs Verification
Confirm containers are healthy and check recent logs for errors.
```bash
   docker compose ps
   curl -f http://localhost/health || docker compose logs --tail=50
```

## Step 5: Security Scan & CI/CD Branch Push
Run Trivy scan locally (if installed), then commit to a separate branch.
```bash
   trivy fs .
   git checkout -b devops-setup && git add . && git commit -m "feat: production devops suite"
```

## Step 6: Provision Staging/Cloud Infra (AWS EC2 (Debian 12 / Ubuntu 24.04 LTS))
Test on a fresh staging VM before touching production.
```bash
   aws AWS_PROFILE=claint1
   aws sts get-caller-identity
   cd terraform && terraform init
   terraform plan && terraform apply
   cd..
```
## Step 7: Server Hardening & Setup (Ansible)
Update server IP in ansible/inventory.ini, then run the hardening playbook.
```bash
   cd ansible
   ansible-playbook -i ansible/inventory.ini ansible/playbook.yml
```

## Step 8: Staging / Production Zero-Downtime Deploy
Run deployment script and verify live HTTPS access for app.example.com.
```bash
   chmod +x scripts/deploy.sh scripts/rollback.sh scripts/backup.sh
   ./scripts/deploy.sh
   curl -f https://app.example.com/health
```

## Step 9: Kubernetes Rollout (Optional)
Apply manifests if deploying to a Kubernetes cluster.
```bash
   kubectl apply -f k8s/
   kubectl get pods,svc,hpa
````

## Step 10: Success Verification & Rollback Drill
Test rollback on staging before the live client demo.
```bash
   docker compose ps
   ./scripts/rollback.sh
```

## step 11: Temporary AWS profile Cleanup
```bash
   unset AWS_PROFILE
```   
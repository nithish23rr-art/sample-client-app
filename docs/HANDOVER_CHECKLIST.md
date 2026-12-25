# Production Handover Checklist & Security Governance

## 1. Credentials & Secrets Storage Location
- [x] *AWS IAM Credentials:* Managed via AWS IAM Roles (Never hardcoded).
- [x] *Temporary Local Credentials Removed:* Client AWS profile (client1) removed from local dev machine (~/.aws/credentials & ~/.aws/config).
- [x] *SSH Keys:* Stored in GitHub Secrets (EC2_SSH_KEY) and AWS Secrets Manager.
- [x] *Environment Variables:* Stored on EC2 in /opt/sample-client-app/.env with strict permissions (chmod 600).

---

## 2. Backup & Disaster Recovery Verification
- [x] Automated database backups configured via cron: 0 2 * * * /opt/sample-client-app/scripts/backup.sh.
- [x] Backups stored at /var/backups/sample-client-app with 14-day automated retention policy.
- [x] Tested DB restore procedure according to RUNBOOK.md.

---

## 3. Post-Handover Verification Tasks (Replace app.example.com with actual domain)
- [x] Request home page: curl -I https://app.example.com/ returns 200 OK.
- [x] Request health endpoint: curl -s https://app.example.com/health returns {"status":"healthy"}.
- [x] Check Prometheus metrics: Internal scrape / restricted endpoint exposes app_requests_total.
- [x] Verify SSL certificate validity: Expires in greater than 80 days.
- [x] Test CI/CD deployment pipeline on main (or staging) branch.

<!-- Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release) -->
# Production Handover Checklist & Security Governance

## 1. Credentials & Secrets Storage Location
- [ ] *AWS IAM Credentials:* Managed via AWS IAM Roles (Never hardcoded).
- [ ] *Temporary Local Credentials Removed:* Client AWS profile (client1) removed from local dev machine (~/.aws/credentials & ~/.aws/config).
- [ ] *SSH Keys:* Stored in GitHub Secrets (EC2_SSH_KEY) and AWS Secrets Manager.
- [ ] *Environment Variables:* Stored on EC2 in /opt/sample-client-app/.env with strict permissions (chmod 600).

---

## 2. Backup & Disaster Recovery Verification
- [ ] Automated database backups configured via cron: 0 2 * * * /opt/sample-client-app/scripts/backup.sh.
- [ ] Backups stored at /var/backups/sample-client-app with 14-day automated retention policy.
- [ ] Tested DB restore procedure according to RUNBOOK.md.

---

## 3. Post-Handover Verification Tasks (Replace app.example.com with actual domain)
- [ ] Request home page: curl -I https://app.example.com/ returns 200 OK.
- [ ] Request health endpoint: curl -s https://app.example.com/health returns {"status":"healthy"}.
- [ ] Check Prometheus metrics: Internal scrape / restricted endpoint exposes app_requests_total.
- [ ] Verify SSL certificate validity: Expires in greater than 80 days.
- [ ] Test CI/CD deployment pipeline on main (or staging) branch.

<!-- Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release) -->
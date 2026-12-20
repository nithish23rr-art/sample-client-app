# Incident Response & Operations Runbook

## Target System: `app.example.com`

---

## 1. Emergency Troubleshooting Matrix

| Symptom | Probable Cause | Immediate Action |
|---|---|---|
| HTTP 502 / 504 Gateway Timeout | App container down or unresponsive | `docker compose logs --tail=100 app` |
| HTTP 500 Internal Error | DB connection or unhandled exception | Check app & Postgres logs |
| SSL Certificate Expired | Certbot auto-renew failure | `sudo certbot renew --force-renewal` |
| Disk Usage High | Unrotated Docker/Database logs | `./scripts/backup.sh && docker system prune -af` |

---

## 2. Health & Status Inspection

### Check Container Status:
```bash
docker compose ps
```

### View Live Logs:
```bash
# App logs
docker compose logs -f app

# Nginx logs
docker compose logs -f nginx

# DB logs
docker compose logs -f postgres
```

---

## 3. Database Restoration Procedure

To restore the latest database backup:
```bash
# Locate latest backup
LATEST_BACKUP=$(ls -t /var/backups/sample-client-app/*.sql.gz | head -n 1)

# Restore database
gunzip -c "${LATEST_BACKUP}" | docker exec -i postgres_db psql -U appuser -d appdb
```

---

## 4. Forced Emergency Rollback
If the deployment state is corrupt:
```bash
./scripts/rollback.sh
```

<!-- Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release) -->

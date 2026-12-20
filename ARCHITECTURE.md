# Enterprise Infrastructure & CI/CD Architecture

```mermaid
flowchart TD
    Client([Client Request]) -->|HTTPS / 443| Nginx[Nginx Reverse Proxy & SSL]
    Nginx -->|Proxy Pass / 5000| App[Flask App Container]
    App -->|Reads/Writes| DB[(PostgreSQL Database)]
    App -->|Cache| Redis[(Redis Cache)]
    
    subgraph Operations["Operations & Monitoring"]
        Prometheus[Prometheus Metrics] -->|Scrapes /metrics| App
        Vector[Vector Log Shipper] -->|Docker Logs| Vector
    end

    subgraph CI_CD["Automation & CI/CD"]
        GitHub[GitHub Repo] -->|Push to main| GHA[GitHub Actions CI/CD]
        GHA -->|1. Flake8 Linting| GHA
        GHA -->|2. Trivy Security Scan| GHA
        GHA -->|3. SSH Deploy| EC2[AWS EC2 Instance]
        EC2 -->|Deploy Script| App
    end
```

## Security & Reliability Design Features
- **Zero-Trust Container Security:** Runs as non-root user `appuser` (UID 10001).
- **TLS/SSL Encryption:** Enforced via Nginx with HSTS and TLS 1.2/1.3 only.
- **Automated Healthchecks:** Docker & Nginx periodically query `/health` endpoint.
- **State Persistence:** Database and Redis data stored on isolated named Docker volumes.

<!-- Updated Version: World-Class Enterprise Production-Ready (2026 Stable Release) -->

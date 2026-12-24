# Enterprise Infrastructure & CI/CD Architecture

```mermaid
flowchart TD
    Client([Client Request]) -->|HTTPS / 443| Nginx[Nginx Reverse Proxy & SSL]

    subgraph AWS["AWS Cloud (VPC / Security Group)"]
        subgraph EC2["AWS EC2 Instance (Docker Compose)"]
            Nginx -->|Proxy Pass / 5000| App[Flask App Container]
            App -->|Reads/Writes| DB[(PostgreSQL Database)]
            App -->|Cache| Redis[(Redis Cache)]
            Prometheus[Prometheus Metrics] -->|Scrapes /metrics| App
            App -.->|Container Logs| Vector[Vector Log Shipper]
        end
    end

    subgraph IaC["Infrastructure & Config Management"]
        TF[Terraform] -->|Provisions| AWS
        Ansible[Ansible] -->|Hardens & Configures| EC2
    end

    subgraph CI_CD["Automation & CI/CD"]
        GitHub[GitHub Repo] -->|Push to main| GHA[GitHub Actions CI/CD]
        GHA -->|1. Flake8, 2. Trivy Scan| Deploy[SSH Deploy Script]
        Deploy -->|Updates| App
    end
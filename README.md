# my-first-wordpress-website

A WordPress / WooCommerce e-commerce site for **merchandise.amreshkadian.com**.  
The repository is structured to support local development and deployment to any major cloud provider.

---

## Repository layout

```
.
├── website/          # WordPress local development (Docker Compose)
│   ├── docker-compose.yml
│   ├── .env.example  # copy to .env and fill in secrets
│   ├── themes/       # custom / child themes go here
│   ├── plugins/      # custom plugins go here
│   └── uploads/      # wp-content/uploads (excluded from git)
│
├── deployment/       # Infrastructure-as-Code (Terraform)
│   ├── modules/
│   │   └── wordpress/  # shared variables / outputs module
│   ├── aws/            # Amazon Web Services (ECS Fargate + RDS)
│   ├── gcp/            # Google Cloud (Cloud Run + Cloud SQL)
│   ├── azure/          # Microsoft Azure (Container Apps + Azure MySQL)
│   └── oracle/         # Oracle Cloud (Container Instances + MySQL DB Service)
│
└── data/             # Database seeds and exports
    ├── seeds/        # SQL files auto-loaded on first MySQL container start
    └── exports/      # Database dumps / backups
```

---

## Running locally

**Prerequisites:** [Docker Desktop](https://www.docker.com/products/docker-desktop/) (includes Docker Compose v2).

```bash
# 1. Copy the example env file and customise if needed
cp website/.env.example website/.env

# 2. Start WordPress + MySQL
cd website
docker compose up -d

# 3. Open the site
open http://localhost:8080
```

WordPress will be available at **http://localhost:8080**.  
Complete the WordPress installer, then install **WooCommerce** from the plugin screen.

### Stopping / cleaning up

```bash
# Stop containers (data is preserved in Docker volumes)
docker compose down

# Remove containers AND all data volumes (full reset)
docker compose down -v
```

---

## Deploying to a cloud provider

Each subdirectory under `deployment/` contains a standalone Terraform configuration.  
All configurations share the same `deployment/modules/wordpress` module for common variables.

### General steps

```bash
cd deployment/<aws|gcp|azure|oracle>

# 1. Copy the example vars file and fill in secrets
cp terraform.tfvars.example terraform.tfvars

# 2. Initialise Terraform
terraform init

# 3. Preview changes
terraform plan

# 4. Apply
terraform apply
```

> **Note:** The cloud-specific `main.tf` files contain `TODO` comments where you will add
> the actual cloud resources (VPC, managed database, container service, load balancer, DNS).
> They serve as the scaffolding and starting point.

---

## Contributing / upgrading

1. Custom themes belong in `website/themes/`.
2. Custom plugins belong in `website/plugins/`.
3. Database seed scripts (`.sql`) go in `data/seeds/` — they are loaded automatically on first container start.
4. Export snapshots go in `data/exports/` (see `data/exports/README.md` for helper commands).

---

## Domain

The production domain is **merchandise.amreshkadian.com** (configured in each cloud deployment's `terraform.tfvars`).

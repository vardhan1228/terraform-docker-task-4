# Terraform (local Docker) — README

This folder contains a small Terraform configuration that uses the Docker provider to pull an `nginx:latest` image and run it as a container on the machine where Terraform is executed. It's intentionally minimal and useful for local testing or CI jobs that have Docker available.

Files in this folder

- `main.tf` — creates a Docker image resource (pulls `nginx:latest`) and a Docker container exposing port 8080 on the host to container port 80.
- `provider.tf` — configures the `kreuzwerker/docker` provider with a pinned version (~> 3.0.2).
- `.terraform/`, `.terraform.lock.hcl`, `terraform.tfstate` — Terraform metadata and state (auto-created).

What this configuration does

- Pulls the `nginx:latest` image from Docker Hub (as `docker_image.nginx_image`).
- Creates a container named `terraform-nginx` from that image and maps host port `8080` to container port `80`.

Prerequisites

- Docker installed and running on your machine (Windows: Docker Desktop) and accessible to the user running Terraform.
- Terraform installed (>= 1.0 recommended). On Windows, you can install Terraform via Chocolatey: `choco install terraform -y`.
- The user running Terraform must have permissions to interact with Docker (e.g., be in the `docker-users` group on Windows or run Docker Desktop as admin).

Security note

This setup is suitable for local development and testing only. Do not use this configuration as-is for public-facing production workloads.

PowerShell deployment steps (local machine)

Open PowerShell in this `terraform` directory.

1) Initialize Terraform

```powershell
terraform init
```


3) Plan the changes

```powershell
terraform plan
```

4) Apply the plan

```powershell
terraform apply 
```

After apply, the container `terraform-nginx` should be running and you can visit http://localhost:8080 to see the Nginx welcome page (unless your host firewall blocks that port).

5) Destroy when done

```powershell
terraform destroy -auto-approve
```

Troubleshooting

- Provider errors about connecting to Docker: ensure Docker is running and the client can reach the Docker daemon. On Windows, Docker Desktop must be started.
- Port collision: if port 8080 is already in use, update `main.tf` to use a different host `external` port.
- Stuck state or lock: with local state (`terraform.tfstate`) you can remove the state file to re-run, but be careful — this loses tracking of created resources.


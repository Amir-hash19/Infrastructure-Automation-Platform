# Infrastructure Automation Platform

An infrastructure automation project built with **Terraform, Ansible, and Docker** to provision and configure a local infrastructure environment.

The project demonstrates Infrastructure as Code (IaC), configuration management, container deployment, and basic server security automation.

## Overview

The main goal of this project is to automate infrastructure provisioning and configuration through repeatable and maintainable workflows.

Terraform is responsible for provisioning Docker resources, while Ansible handles container deployment and system security configuration.

### Key Features

- Infrastructure provisioning with Terraform.
- Docker network and volume management.
- Environment-based resource creation using `for_each`.
- Automated Nginx container deployment with Ansible.
- Dynamic integration between Terraform outputs and Ansible.
- SSH security configuration.
- Firewall management using UFW.
- Reusable and declarative infrastructure configuration.

## Architecture

The project follows a simple Terraform + Ansible workflow:

```text
              Infrastructure Automation
                         |
             +-----------+-----------+
             |                       |
          Terraform                Ansible
             |                       |
      Docker Resources          Configuration
             |                       |
      +------+-------+          +----+------+
      |              |          |           |
   Networks       Volumes    Nginx       Security
      |              |      Container    Hardening
      +--------------+          |
             |                  |
       Terraform Outputs -------+
             |
      JSON Integration
```

### Technology Stack

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure provisioning |
| Ansible | Configuration management |
| Docker | Container runtime |
| Nginx | Web server |
| UFW | Firewall management |
| OpenSSH | Remote access security |
| Ubuntu | Host operating system |

## Project Structure

```text
Infrastructure Automation Platform/
├── ansible/
│   ├── inventory/
│   │   ├── inventory.ini
│   │   ├── deploy.yml
│   │   └── terraform_outputs.json
│   └── playbooks/
│       ├── security.yml
│       └── ssh-hardening.yml
│
├── docker/
│
├── docs/
│
├── monitoring/
│   └── prometheus/
│       └── prometheus.yml
│
├── terraform/
│   ├── main.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── locals.tf
│   └── outputs.tf
│
├── .gitignore
├── LICENSE
└── README.md
```

## Prerequisites

Make sure the following tools are installed:

- Ubuntu Linux
- Terraform 1.5+
- Docker Engine
- Ansible
- `community.docker` Ansible collection
- Python Docker SDK

Install the required Ansible dependencies:

```bash
sudo apt update
sudo apt install -y ansible python3-docker
ansible-galaxy collection install community.docker
```

## Getting Started

### 1. Clone the Repository

```bash
git clone <repository-url>
cd "Infrastructure Automation Platform"
```

### 2. Provision Infrastructure with Terraform

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform fmt
terraform validate
```

Review the planned infrastructure changes:

```bash
terraform plan
```

Apply the configuration:

```bash
terraform apply
```

Terraform provisions Docker networks and volumes for the configured environments.

### 3. Export Terraform Outputs

Export the infrastructure information as JSON so Ansible can consume the generated resource names:

```bash
terraform output -json > ../ansible/inventory/terraform_outputs.json
```

This allows Ansible to use Terraform-managed resources instead of relying on hardcoded values.

### 4. Deploy Nginx with Ansible

Return to the project root:

```bash
cd ..
```

Run the deployment playbook:

```bash
ansible-playbook \
  -i ansible/inventory/inventory.ini \
  ansible/inventory/deploy.yml
```

The playbook deploys the Nginx container and connects it to the Docker network and volume created by Terraform.

### 5. Configure Firewall Security

Run the security playbook:

```bash
ansible-playbook \
  -i ansible/inventory/inventory.ini \
  ansible/playbooks/security.yml \
  --ask-become-pass
```

The playbook configures UFW with the following policies:

- Deny incoming traffic by default.
- Allow outgoing traffic.
- Configure SSH access on port `22`.
- Allow web traffic on ports `81` and `8080`.
- Enable firewall logging.

### 6. Apply SSH Hardening

Run the SSH hardening playbook:

```bash
ansible-playbook \
  -i ansible/inventory/inventory.ini \
  ansible/playbooks/ssh-hardening.yml \
  --ask-become-pass
```

The current SSH configuration includes:

- Disable direct root login.
- Enable public key authentication.

Password authentication remains enabled until SSH key-based access is properly configured and tested.

## Verification

### Check Docker Resources

```bash
docker network ls
docker volume ls
docker ps
```

### Check Firewall Status

```bash
sudo ufw status verbose
```

### Check SSH Configuration

```bash
sudo sshd -T | grep -E \
'^(permitrootlogin|passwordauthentication|pubkeyauthentication)'
```

### Test Nginx

Open the following address in your browser:

```text
http://localhost:8080
```

Or use curl:

```bash
curl -I http://localhost:8080
```

## Infrastructure Design

### Terraform

Terraform manages Docker resources declaratively.

The project uses `for_each` to create resources for multiple environments from a single configuration.

For example:

```hcl
environments = {
  dev = {
    network_driver = "bridge"
  }

  staging = {
    network_driver = "bridge"
  }

  production = {
    network_driver = "bridge"
  }
}
```

This approach reduces configuration duplication and makes environment management easier.

### Ansible

Ansible automates infrastructure configuration and deployment.

The playbooks are responsible for:

- Deploying Docker containers.
- Connecting containers to Terraform-managed networks.
- Mounting Docker volumes.
- Configuring UFW.
- Applying basic SSH hardening.

## Security Considerations

- Root SSH login is disabled.
- Firewall incoming traffic is denied by default.
- Only required inbound ports are allowed.
- SSH password authentication has not been disabled because public key access has not yet been fully configured and tested.
- Terraform state files and private credentials should not be committed to Git.

## Limitations

This project currently focuses on a local Docker-based environment.

- Infrastructure is provisioned locally rather than on a cloud provider.
- The current Ansible inventory targets localhost.
- Production deployment and remote host management are not included.
- Monitoring and automated health checks are not part of the current implementation.

## Future Improvements

Potential extensions include:

- Remote infrastructure provisioning.
- Automated health checks.
- Prometheus and Grafana monitoring.
- CI/CD integration.
- Multi-host Ansible deployment.

## License

This project is licensed under the terms of the [LICENSE](LICENSE) file.
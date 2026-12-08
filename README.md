
# Automated Deployment & Monitoring of an E-Commerce Website

A student DevOps project that provisions Docker containers with Terraform, deploys a static e-commerce website with Ansible, and configures Nagios to monitor the website.

## 1. Project Overview

This project demonstrates a basic Infrastructure-as-Code and configuration-management workflow.

The project uses the following tools:

1. **Terraform:** Creates and manages Docker infrastructure.
2. **Docker:** Runs the website and monitoring services in containers.
3. **Ansible:** Automates website deployment and Nagios configuration.
4. **Nginx:** Hosts the e-commerce website.
5. **Nagios:** Monitors website availability and services.

The website is a static front-end project developed using HTML, CSS, and JavaScript.

## 2. Project Objectives

- Automate infrastructure provisioning using Terraform.
- Deploy an e-commerce website using Docker.
- Automate website configuration using Ansible.
- Configure Nagios for website monitoring.
- Check website availability and HTTP responses.
- Understand the practical implementation of DevOps tools.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure provisioning |
| Docker | Containerization |
| Ansible | Configuration management |
| Nginx | Web server |
| Nagios | Monitoring |
| HTML | Website structure |
| CSS | Website styling |
| JavaScript | Website functionality |

## 4. Project Folder Structure

```text
devops-project/
│
├── website/
│   ├── index.html
│   ├── products.html
│   ├── product.html
│   ├── cart.html
│   ├── payment.html
│   ├── success.html
│   ├── contact.html
│   │
│   ├── css/
│   │   └── style.css
│   │
│   └── js/
│       ├── script.js
│       ├── pay.js
│       └── success.js
│
├── terraform/
│   └── main.tf
│
├── ansible/
│   ├── site.yml
│   └── files/
│       └── website.cfg
│
├── terraform-redis/
│   └── main.tf
│
├── README.md
└── .gitignore
```

The terraform-redis directory contains a separate Redis container and volume configuration. It is not part of the main website-and-Nagios deployment sequence.

## 5. Prerequisites

Before running the project, install the following:

- Docker Desktop
- Terraform
- Ansible
- Git

On Windows, Ansible can be executed through WSL (Windows Subsystem for Linux).

Check whether the tools are installed:

```bash
docker --version
docker info
terraform version
ansible --version
```

Make sure Docker Desktop is running before starting the deployment.

## 6. How to Run the Project

### Step 1: Start Docker

Open Docker Desktop and wait until Docker Engine is running.

Verify Docker:

```bash
docker info
```

### Step 2: Provision Infrastructure Using Terraform

Open the terminal and navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Check the execution plan:

```bash
terraform plan
```

Create the infrastructure:

```bash
terraform apply
```

Type `yes` when prompted.

Terraform creates:

- Docker network: devops-net
- Website container: website
- Monitoring container: nagios

### Step 3: Deploy Website Using Ansible

Navigate to the Ansible directory:

```bash
cd ansible
```

Run the Ansible playbook:

```bash
ansible-playbook site.yml
```

The playbook performs the following operations:

1. Copies website files into the Nginx container.
2. Copies Nagios host and service configuration.
3. Restarts Nagios after configuration is copied.
4. Checks website availability using an HTTP request.
5. Verifies that the website returns HTTP 200.

### Step 4: Access the Website

Open your browser and visit:

http://localhost:8090

The e-commerce website should be accessible.

### Step 5: Access Nagios Monitoring

Open:

http://localhost:8082/nagios

Log in using the credentials configured for your Nagios Docker image.

Check the website host and its configured services.

## 7. Docker Containers

The project uses two main containers.

| Container | Purpose |
|---|---|
| Website | Hosts the e-commerce website using Nginx |
| Nagios | Monitors website availability |

The containers communicate through a Docker network named devops-net.

## 8. Nagios Monitoring

Nagios is used to monitor the availability of the website.

The configuration file is:

```text
ansible/files/website.cfg
```

It contains the following monitoring checks:

- **HTTP Check:** Checks whether the website is responding to HTTP requests.
- **PING Check:** Checks network reachability of the configured host.

These checks help identify whether the website is available or experiencing problems.

## 9. Project Architecture

```text
             Developer
                 |
                 v
             Terraform
                 |
          Docker Infrastructure
                 |
          +------+------+
          |             |
          v             v
      Nginx           Nagios
     Container       Container
          |             |
          |             |
          v             v
      Website       Monitoring
          ^
          |
        Ansible
          |
     Configuration
     and Deployment
          |
          v
     HTTP Verification
```

## 10. Useful Commands

### Docker Commands

Check running containers:

```bash
docker ps
```

View all containers:

```bash
docker ps -a
```

View website logs:

```bash
docker logs website
```

View Nagios logs:

```bash
docker logs nagios
```

### Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

View execution plan:

```bash
terraform plan
```

Apply configuration:

```bash
terraform apply
```

Destroy Terraform-managed resources:

```bash
terraform destroy
```

Use terraform destroy only when you intend to remove the project's managed infrastructure.

### Ansible Commands

Execute the playbook:

```bash
ansible-playbook site.yml
```

## 11. Troubleshooting

### Problem 1: Docker is not running

Solution:

- Open Docker Desktop.
- Wait for Docker Engine to start.
- Run `docker info` again.

### Problem 2: Website is not opening

Solution:

Check whether the website container is running:

```bash
docker ps
```

Check container logs:

```bash
docker logs website
```

Verify that port 8090 is correctly published.

### Problem 3: Ansible is not working

Solution:

- Check Ansible installation.
- Verify Docker connectivity.
- Confirm that the correct project directories exist.
- Run the playbook again.

### Problem 4: Nagios is not monitoring the website

Solution:

- Check whether the Nagios container is running.
- Verify the website.cfg file.
- Check Nagios container logs.
- Verify that the configuration was copied successfully.

## 12. Project Results

The project demonstrates the following outcomes:

- Infrastructure can be provisioned using Terraform.
- Docker containers can host the website and monitoring application.
- Ansible automates website deployment.
- Nagios provides HTTP and PING monitoring.
- Website availability can be checked automatically.

## 13. Limitations and Future Scope

Future improvements can include:

- Implementing a CI/CD pipeline.
- Using Jenkins or GitHub Actions.
- Adding more detailed monitoring checks.
- Implementing automated alert notifications.
- Using persistent storage and backup mechanisms.
- Using pinned Docker image versions.
- Improving deployment security.
- Making monitoring and verification ports configurable.

## 14. Conclusion

This project demonstrates the practical implementation of DevOps concepts through automated deployment and monitoring of an e-commerce website.

By integrating Terraform, Docker, Ansible, Nginx, and Nagios, the project reduces manual deployment tasks and demonstrates basic infrastructure automation, configuration management, containerization, and monitoring.

It provides practical knowledge of how different DevOps tools work together in a deployment environment.

---

**Project Title:** Automated Deployment & Monitoring of an E-Commerce Website

**Domain:** DevOps

**Technologies:** Terraform, Ansible, Docker, Nginx, Nagios, HTML, CSS, JavaScript.

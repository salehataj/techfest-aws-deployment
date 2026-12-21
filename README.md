# techfest-aws-deployment

# Tech Fest - Automated Website Deployment on AWS
## Project Overview
This project automates the deployment of a university Tech Fest website
using Terraform, Ansible and AWS.
Terraform provisions the cloud infrastructure, Ansible configures the
Ubuntu web servers, and an AWS Application Load Balancer distributes
incoming HTTP requests between the servers.
## Technologies Used
- AWS
- Terraform
- Ansible
- Ubuntu 24.04
- Nginx
- GitHub
- Python
## Architecture
```mermaid
flowchart TD
    A[Website Visitors] --> B[Application Load Balancer]
    B --> C[Target Group]
    C --> D[Ubuntu EC2 - Web 1]
    C --> E[Ubuntu EC2 - Web 2]
    D --> F[Nginx]
    E --> G[Nginx]
    H[Terraform] --> I[AWS Infrastructure]
    I --> B
    I --> D
    I --> E
    J[Ansible] --> D
    J --> E
    K[S3 Remote State] --> H
``
## Network Design
- VPC CIDR: 10.0.0.0/16
- Public subnet 1: 10.0.1.0/24
- Public subnet 2: 10.0.2.0/24
- Two different Availability Zones
- One Internet Gateway
- One public route table
Both subnets are public because the application load balancer
is internet-facing and the EC2 servers require outbound internet
access for initial configuration.
## Web Server
Nginx is used because it is lightweight and suitable for hosting
static HTML websites.
Ansible copies the website template to both EC2 instances.
The website displays the server identity dynamically.

## Security

- SSH is restricted to the administrator's public IP.
- HTTP is publicly accessible through the load balancer.
- EC2 HTTP traffic is accepted only from the load balancer.
- Private SSH keys are not stored in GitHub.
- Terraform state is stored in a private S3 bucket.
- EBS root volumes are encrypted.

## Cost Management

- Two small EC2 instances are used.
- No NAT Gateway is created.
- Resources have Project and Environment tags.
- Unused infrastructure is removed with terraform destroy.
- The remote state bucket is retained separately.

## Extra Feature

A Python inventory generation script automatically retrieves
EC2 public IP addresses from Terraform outputs and creates
the Ansible inventory.
This avoids manually updating IP addresses after rebuilding
the infrastructure.
## Deployment Instructions
### Initialize Terraform
```bash
cd terraform
terraform init
```
### Validate and deploy
```bash
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
```
### Generate Ansible inventory
```bash
cd ../ansible
python3 generate_inventory.py
```
### Test connectivity
```bash
ansible all -m ping
```
### Deploy website
```bash
ansible-playbook site.yml
```
### Verify infrastructure
```bash
cd ../terraform
terraform plan
```
### Destroy infrastructure

```bash
terraform destroy
```
## Cost and Resource Cleanup

The EC2 instances, load balancer, VPC and associated
project resources are destroyed after the demonstration.

The S3 remote state bucket is retained separately.

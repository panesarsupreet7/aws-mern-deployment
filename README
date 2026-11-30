
# AWS MERN Application Deployment using Terraform and Ansible

## Project Overview

This project demonstrates the end-to-end deployment of a MERN-based application on AWS using **Terraform** for Infrastructure as Code (IaC) and **Ansible** for configuration management.

The infrastructure consists of a Web EC2 instance hosted in a public subnet and a Database EC2 instance hosted in a private subnet. Terraform automates infrastructure provisioning, while Ansible automates server configuration, application deployment, database installation and frontend configuration.

The TravelMemory application is deployed using Node.js for the backend, React for the frontend, MongoDB for database storage, PM2 for backend process management and Nginx for frontend hosting.

---

## Architecture

The project follows a secure AWS architecture using a public and private subnet within a VPC.

```mermaid
flowchart TD
    A[Internet / User] --> B[Internet Gateway]
    B --> C[Public Subnet]
    C --> D[Web EC2 - Nginx / React / Node.js]
    D --> E[Private Subnet]
    E --> F[Database EC2 - MongoDB]
    D --> G[NAT Gateway]
    G --> B
```

### Architecture Components

- **VPC:** Isolated AWS network environment.
- **Public Subnet:** Hosts the Web EC2 instance.
- **Private Subnet:** Hosts the Database EC2 instance.
- **Internet Gateway:** Enables internet connectivity for resources in the public subnet.
- **NAT Gateway:** Enables outbound internet access for private subnet resources.
- **Web EC2:** Hosts the Node.js backend and React frontend.
- **Database EC2:** Hosts MongoDB.
- **Nginx:** Serves the React frontend.
- **PM2:** Manages the Node.js backend process.

---

## Technology Stack

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Ansible | Configuration management |
| EC2 | Compute instances |
| VPC | Network isolation |
| Public and Private Subnets | Network segmentation |
| Internet Gateway | Internet connectivity |
| NAT Gateway | Private subnet outbound connectivity |
| Security Groups | Network access control |
| IAM | AWS permissions and roles |
| Ubuntu | Server operating system |
| Node.js | Backend runtime |
| React | Frontend application |
| MongoDB | Database |
| PM2 | Node.js process management |
| Nginx | Frontend web server |
| Git | Source code version control |

---

## AWS Infrastructure

The infrastructure was provisioned using Terraform.

### Resources Created

- VPC
- Public Subnet
- Private Subnet
- Internet Gateway
- NAT Gateway
- Elastic IP
- Route Tables
- Public and Private Routes
- Security Groups
- IAM Role and Instance Profile
- Web EC2 Instance
- Database EC2 Instance

### Terraform Configuration

Terraform was used to provision the infrastructure through reusable configuration files.

The configuration includes:

- AWS provider configuration
- Variables
- VPC and subnet configuration
- Gateway configuration
- Route tables
- Security Groups
- IAM configuration
- EC2 instances
- Outputs

---

## Project Structure

```text
aws-mern-project/
│
├── terraform/
│   ├── provider.tf
│   ├── variables.tf
│   ├── vpc.tf
│   ├── subnets.tf
│   ├── gateways.tf
│   ├── route_tables.tf
│   ├── security_groups.tf
│   ├── iam.tf
│   ├── ec2.tf
│   ├── outputs.tf
│   └── terraform.tfvars
│
├── ansible/
│   ├── inventory/
│   │   └── hosts.ini
│   └── playbooks/
│       ├── webserver.yml
│       ├── mongodb.yml
│       ├── deploy-app.yml
│       ├── backend-config.yml
│       └── frontend-nginx.yml
│
├── app/
│   └── TravelMemory/
│       ├── backend/
│       └── frontend/
│
├── docs/
│
├── screenshots/
│
├── .gitignore
└── README.md
```

---

## Deployment Workflow

### Step 1 — Provision Infrastructure using Terraform

Terraform was used to initialize, validate and generate the infrastructure deployment plan.

```bash
cd terraform
terraform init
terraform validate
terraform plan
```

![Terraform Plan](./screenshots/01-Terraform-plan.png)

### Step 2 — Apply Terraform Configuration

Terraform was used to deploy the AWS infrastructure.

```bash
terraform apply
```

![Terraform Apply](./screenshots/02-terraform-apply.png)

### Step 3 — Verify EC2 Instances

The EC2 instances were verified in the AWS Management Console after Terraform deployment.

![EC2 Instances](./screenshots/03-ec2-instances.png)

The Web EC2 instance was deployed in the public subnet, while the Database EC2 instance was deployed in the private subnet.

### Step 4 — Verify VPC and Network Configuration

The VPC and network configuration were verified in the AWS Management Console.

![VPC Network](./screenshots/04-vpc-network.png)

The network infrastructure includes public and private subnets, gateways and routing configuration.

### Step 5 — Verify Security Groups

Security Groups were configured to control inbound and outbound traffic for the Web EC2 and Database EC2 instances.

![Security Groups](./screenshots/05-security-groups.png)

### Step 6 — Verify SSH Access to Web EC2

SSH connectivity to the Web EC2 instance was verified using the configured SSH key.

```bash
ssh web-jump
```

![SSH Web Server](./screenshots/06-ssh-web-server.png)

### Step 7 — Verify Ansible Connectivity

Ansible connectivity to the Web EC2 instance was verified before performing configuration management tasks.

```bash
ansible web -i ansible/inventory/hosts.ini -m ping
```

![Ansible Ping](./screenshots/07-ansible-ping.png)

### Step 8 — Configure Web Server

Ansible was used to automate the installation of the required server packages and dependencies on the Web EC2 instance.

```bash
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/webserver.yml
```

![Web Server Configuration](./screenshots/08-mongodb-install.png)

### Step 9 — Verify Ansible Connectivity to Database EC2

Ansible connectivity to the private Database EC2 instance was verified through the Web EC2 jump host.

```bash
ansible db -i ansible/inventory/hosts.ini -m ping
```

![Ansible DB Connectivity](./screenshots/09-ansible-db-connectivity.png)

### Step 10 — Install MongoDB using Ansible

Ansible was used to automate MongoDB installation and configuration on the private Database EC2 instance.

```bash
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/mongodb.yml
```

```bash
sudo systemctl status mongod
```

![MongoDB Installation](./screenshots/10-mongodb-install.png)

### Step 11 — Verify MongoDB Service

The MongoDB service was verified to ensure that the database service was running successfully.

```bash
sudo systemctl status mongod
```

![MongoDB Service Status](./screenshots/11-mongodb-service-status.png)

### Step 12 — Restart and Verify MongoDB

MongoDB was restarted to verify service availability and configuration.

```bash
sudo systemctl restart mongod
sudo systemctl status mongod
```

![MongoDB Restart Verification](./screenshots/12-mongodb-restart-verified.png)

### Step 13 — Deploy TravelMemory Application

Ansible was used to automate the application deployment on the Web EC2 instance.

The deployment included cloning the TravelMemory repository and installing the required backend and frontend dependencies.

```bash
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/deploy-app.yml
```

![Application Deployment](./screenshots/13-app-repository-deployed.png)

### Step 14 — Configure Backend

The Node.js backend was configured to connect to MongoDB hosted on the private Database EC2 instance.

Backend configuration included environment configuration, MongoDB connectivity, CORS configuration and PM2 process management.

```bash
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/backend-config.yml
```

Backend verification:

```bash
pm2 status
```

![Backend Configuration](./screenshots/14-backend-config.png)

### Step 15 — Configure Frontend and Nginx

Ansible was used to automate frontend build and Nginx configuration on the Web EC2 instance.

The deployment included installing Nginx, building the React frontend, configuring Nginx to serve the frontend and validating the Nginx configuration.

```bash
ansible-playbook -i ansible/inventory/hosts.ini ansible/playbooks/frontend-nginx.yml
```

Verification:

```bash
sudo nginx -t
sudo systemctl status nginx
```

![Frontend Nginx Deployment](./screenshots/15-frontend-nginx-deployment.png)

### Step 16 — Verify Frontend Application

The deployed TravelMemory application was accessed through the Web EC2 public IP address using a web browser.

Application URL:

```text
http://13.201.63.78
```

![Frontend Running](./screenshots/16-frontend-running.png)

### Step 17 — Verify Backend Health

The backend application health was verified to validate backend service availability.

![Backend Health Check](./screenshots/17-backend-health-check.png)

---

## Application Components

### Frontend

The React frontend was built and deployed using Nginx on the Web EC2 instance.

### Backend

The Node.js backend was deployed and managed using PM2.

### Database

MongoDB was installed and configured on the private Database EC2 instance.

### Configuration Management

Ansible automated installation, configuration and deployment tasks across the Web EC2 and Database EC2 instances.

---

## Security Considerations

- The Database EC2 instance was deployed in a private subnet.
- Security Groups were used to restrict network access.
- SSH access was configured using key-based authentication.
- The private Database EC2 instance was accessed through the Web EC2 jump host.
- IAM roles were used for AWS resource permissions where required.
- Sensitive credentials, SSH keys and Terraform state files should not be committed to GitHub.

---

## Cleanup

AWS resources can incur charges if left running.

To remove the Terraform-managed infrastructure after completing the assignment, navigate to the Terraform directory and execute:

```bash
terraform destroy
```

Review the destruction plan carefully before confirming.

---

## Conclusion

This project demonstrates an end-to-end AWS infrastructure provisioning and application deployment workflow using Terraform and Ansible.

Terraform was used to provision AWS infrastructure, while Ansible automated server configuration, MongoDB installation, application deployment, backend configuration and frontend deployment using Nginx.

The project demonstrates Infrastructure as Code, configuration management, cloud networking, application deployment and infrastructure automation on AWS.

# 🚀 Highly Available Multi-Tier Infrastructure on AWS

## 📖 Overview

This project demonstrates the deployment of a highly available web application on AWS using Infrastructure as Code (Terraform), Configuration Management (Ansible), and Docker.

The infrastructure is designed to provide high availability by deploying the application across multiple Availability Zones behind an Application Load Balancer (ALB).

---

## 🏗️ Architecture

```
                    Internet
                        │
                        ▼
             Application Load Balancer
                     (HTTP : 80)
                        │
          ┌─────────────┴─────────────┐
          ▼                           ▼
     EC2 Instance 1              EC2 Instance 2
      Docker Container            Docker Container
       Flask Application          Flask Application
                │
                ▼
            AWS VPC
```

---

## 🛠️ Technologies Used

- AWS EC2
- AWS VPC
- Public Subnets
- Internet Gateway
- Route Tables
- Security Groups
- Application Load Balancer (ALB)
- Target Groups
- Terraform
- Ansible
- Docker
- Python Flask
- Git & GitHub

---

## 📂 Project Structure

```
Highly Available Multi-Tier Infrastructure
│
├── Terraform/
│   ├── provider.tf
│   ├── variables.tf
│   ├── network.tf
│   ├── security.tf
│   ├── ec2.tf
│   ├── alb.tf
│   └── outputs.tf
│
├── Ansible/
│   ├── ansible.cfg
│   ├── inventory
│   └── deploy.yml
│
├── app/
│   ├── app.py
│   ├── Dockerfile
│   └── requirements.txt
│
├── .gitignore
└── README.md
```

---

## ⚙️ Infrastructure Components

- Custom VPC
- 2 Public Subnets
- Internet Gateway
- Route Table
- Security Group
- 3 EC2 Instances
  - 2 Application Servers
  - 1 Management/Ansible Server
- Application Load Balancer
- Target Group
- Listener
- Docker Containers

---

## 🚀 Deployment Steps

### 1. Provision Infrastructure

```bash
cd Terraform

terraform init
terraform plan
terraform apply
```

---

### 2. Update Ansible Inventory

Update the inventory file with the newly created EC2 public IP addresses.

---

### 3. Test Connectivity

```bash
ansible all -i inventory -m ping
```

---

### 4. Deploy the Application

```bash
ansible-playbook -i inventory deploy.yml
```

---

### 5. Access the Application

Copy the Application Load Balancer DNS Name from AWS and open:

```
http://<ALB-DNS-NAME>
```

---

## 📷 Screenshots

### AWS Infrastructure

### EC2 Instances

  <img width="1912" height="608" alt="image" src="https://github.com/user-attachments/assets/f2f0fa76-e803-4f9c-9633-df6524470363" />

---

 ### Load Balancer

  <img width="1918" height="600" alt="image" src="https://github.com/user-attachments/assets/d02d491b-9916-443a-8360-516a2db6a675" />

---

### Target Group

  <img width="1918" height="600" alt="image" src="https://github.com/user-attachments/assets/4535f2c0-4b95-4ba7-a89f-8892756622fc" />

---

### Security Group

  <img width="1918" height="1017" alt="image" src="https://github.com/user-attachments/assets/8f7d650c-e9ee-4a93-b37d-b6938172b4d1" />

---

### VPC

  <img width="1912" height="1013" alt="image" src="https://github.com/user-attachments/assets/c9bc03d2-9f32-4f13-8d43-c4a0a229cf1a" />

---

### Terraform

  <img width="1907" height="985" alt="image" src="https://github.com/user-attachments/assets/e2ea7b7d-3867-453e-b383-420eec567f17" />


---

### Ansible Deployment

  <img width="1917" height="990" alt="image" src="https://github.com/user-attachments/assets/41e5dcb8-08b5-4f2c-b037-c178667daea2" />

---

### Docker

  <img width="1918" height="986" alt="image" src="https://github.com/user-attachments/assets/df1c7ce3-f133-4fbf-8bcd-46c297375194" />

---

### Application

  <img width="1918" height="976" alt="image" src="https://github.com/user-attachments/assets/929525e1-109d-4d38-bd69-c5408aeff4e8" />
  <img width="1916" height="513" alt="image" src="https://github.com/user-attachments/assets/2dd69ba2-0878-4ddb-bfb5-9351c60420d0" />

---

## 🔄 Request Flow

```
User
   │
   ▼
Application Load Balancer
   │
   ▼
Target Group
   │
 ┌─┴───────────────┐
 ▼                 ▼
EC2 Server 1    EC2 Server 2
 │                 │
 ▼                 ▼
Docker          Docker
 │                 │
 ▼                 ▼
Flask App      Flask App
```

---

## 📚 What I Learned

- Building AWS infrastructure using Terraform
- Creating reusable Infrastructure as Code
- Configuring networking components in AWS
- Managing Security Groups
- Deploying Docker containers with Ansible
- Using an Application Load Balancer for high availability
- Troubleshooting Terraform dependency issues
- Resolving SSH authentication problems
- Understanding Target Groups and Health Checks
- Automating deployments using Ansible

---

## 🐞 Challenges Faced

- SSH Permission Denied (Public Key)
- Host Key Verification Failed
- Incorrect PEM File Permissions
- Docker Permission Issues
- ALB Target Group Port Mismatch
- Terraform Destroy Dependency Delays
- Security Group Configuration Errors
- Ansible Authentication Issues

Each issue was diagnosed and resolved during the project, providing hands-on troubleshooting experience.

---

## 🎯 Future Improvements

- HTTPS using AWS Certificate Manager (ACM)
- Route 53 Custom Domain
- Auto Scaling Group
- CloudWatch Monitoring
- CI/CD using Jenkins
- Kubernetes Deployment (EKS)
- Prometheus & Grafana Monitoring

---

## 👩‍💻 Author

**Evangeline Gifty**

DevOps Engineer | Linux Administrator | AWS | Terraform | Docker | Ansible

---

⭐ If you found this project useful, consider giving it a star!

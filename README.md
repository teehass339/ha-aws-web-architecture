# Highly Available Web Architecture on AWS (Terraform)

This project provisions a production-style AWS infrastructure using **Terraform**, demonstrating a **highly available, secure, and scalable web application**, following AWS Well-Architected Framework best practices.

---

## Architecture Highlights

- Multi-AZ VPC spanning **3 Availability Zones**
- Internet-facing **Application Load Balancer**
- **Auto Scaling Group** for EC2 instances
- EC2 deployed in **private subnets**
- **NAT Gateway** for controlled outbound internet access
- Least-privilege **Security Group** design
- Fully provisioned using **Infrastructure-as-Code (Terraform)**

---

## High-Level Traffic Flow

```bash
Users (Internet)
↓
Application Load Balancer (Public Subnets)
↓
Auto Scaling Group (EC2 in Private Subnets)
↓
NAT Gateway → Internet (Outbound Only)
```

---

## Infrastructure Components

### Networking

- Custom VPC
- Public & private subnets across 3 AZs
- Internet Gateway for inbound internet access
- NAT Gateway for outbound traffic from private subnets
- Separate public/private route tables

### Compute & Scaling

- EC2 instances via **Launch Template**
- **Auto Scaling Group**
  - Configured minimum / desired / maximum capacity
  - Automatic instance replacement on failed health checks

### Load Balancing

- **Application Load Balancer**
  - Distributed across public subnets
  - Connected to ASG target group
  - Health checks ensure traffic only hits healthy instances

### Security Design

- EC2 instances have **no public IP**
- All traffic enters through ALB only
- **Security Groups (least privilege)**:
  - ALB accepts inbound HTTP from internet
  - EC2 accepts inbound only from ALB
- **No SSH** access exposed publicly
- Outbound access enabled **only through NAT Gateway**

---

## Availability & Scalability

- Multi-AZ architecture for high resiliency
- Auto Scaling ensures:
  - High availability
  - Self-healing capability
  - Demand-based scaling
- ALB routes traffic only to healthy instances

---

## Terraform Project Structure

```bash
.
├── alb.tf
├── asg.tf
├── entry-script.sh
├── launch_template.tf
├── main.tf
├── outputs.tf
├── security_groups.tf
├── variables.tf
├── vpc.tf
└── README.md
```

---

## Cost Considerations

- NAT Gateway included to reflect real production architecture
- Designed for **testing & demonstration**
- Remember to destroy resources when finished:

```bash
terraform destroy
```

Deployment

```bash
terraform init
terraform plan
terraform apply
```

After deployment, access your application using the ALB DNS output.

## What This Project Demonstrates

---

```bash
✔ Real-world AWS VPC architecture
✔ Secure network segmentation
✔ High availability & elasticity
✔ Auto Scaling + Load Balancing
✔ Infrastructure-as-Code using Terraform
✔ Cost-aware cloud design decisions
```

## Future Improvements

- CI/CD pipeline for automated provisioning

- Multi-environment setup (dev/stage/prod)

- HTTPS using ACM & Route53

- Convert to reusable Terraform modules

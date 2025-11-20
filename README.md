
# AWS VPC Infrastructure with Terraform

This repository contains a production-ready Terraform configuration for deploying
a fully modular and configurable **Amazon Web Services (AWS) Virtual Private Cloud (VPC)**.
It follows Terraform best practices, uses only input variables (no locals), and is
structured for clarity, reusability, and scalability.

The VPC created by this configuration includes:

- Custom CIDR block
- Public subnets
- Private subnets
- Intra (internal) subnets
- NAT Gateway
- Proper Kubernetes subnet tagging for EKS compatibility
- Highly configurable setup through variables and `terraform.tfvars`

This project can be easily extended with an EKS cluster, EC2 instances, or
additional AWS modules.

---

## 📁 Project Structure

```

.
├── main.tf              # Main Terraform configuration
├── variables.tf         # All input variables
├── outputs.tf           # Useful outputs after apply
├── terraform.tfvars     # Default values for variables (environment config)
└── README.md            # Documentation

````

---

## 🚀 What This Configuration Deploys

This Terraform code provisions:

- A VPC using the official `terraform-aws-modules/vpc/aws` module
- Public, private, and intra subnets across 2 Availability Zones
- NAT gateway for private subnets
- Kubernetes subnet tags:
  - Public subnets → `kubernetes.io/role/elb`
  - Private subnets → `kubernetes.io/role/internal-elb`

This layout fully supports deployments such as:
- Amazon EKS clusters
- Microservices architectures
- Hybrid workloads
- Standard 3-tier AWS applications

---

## 🛠 Requirements

- Terraform ≥ **1.5**
- AWS CLI configured with valid credentials
- An AWS account with permissions to create VPC networking resources

---

## ⚙️ Usage

### 1. Initialize Terraform
```sh
terraform init
````

### 2. Review the planned changes

```sh
terraform plan
```

### 3. Apply the configuration

```sh
terraform apply
```

### 4. Destroy the environment (optional)

```sh
terraform destroy
```


## 🤝 Contributing

This repo is meant to serve as a showcase of Terraform infrastructure work.
Feel free to fork it, improve it, or use it as a template for your own AWS projects.


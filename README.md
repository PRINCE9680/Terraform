# 🚀 AWS VPC Infrastructure using Terraform

This project uses **Terraform** to provision a basic AWS VPC infrastructure, including both public and private subnets, NAT Gateway, Internet Gateway, route tables, Elastic IP, and EC2 instances.

---

## 📂 Project Structure

| File               | Description                                  |
| ------------------ | -------------------------------------------- |
| `main.tf`          | Main Terraform config with all AWS resources |
| `variables.tf`     | Input variable declarations                  |
| `terraform.tfvars` | Variable values for deployment               |
| `provider.tf`      | AWS provider configuration                   |
| `README.md`        | Documentation (this file)                    |

---

## 🛠️ Prerequisites

- **Terraform** installed (v1.0 or later)
- **AWS CLI** configured with appropriate IAM credentials
- A valid **AWS EC2 key pair** in the target region (`us-west-1` by default)

---

## 🌍 Infrastructure Provisioned

- **VPC**
- **1 Public Subnet** (10.0.1.0/24)
- **1 Private Subnet** (10.0.2.0/24)
- **Internet Gateway**
- **NAT Gateway** (for private subnet internet access)
- **Elastic IP** (for NAT Gateway)
- **Public and Private Route Tables**
- **2 EC2 Instances**:
  - Public EC2 with a public IP
  - Private EC2 without a public IP

---

## ⚙️ How to Deploy

1. **Clone the repository**:

   git clone <your-repo-url>
   cd <your-repo-directory>

2. **Initialize Terraform**:

terraform init

3. **Preview the plan**:

terraform plan

4. **Apply the configuration**:

terraform apply

Type yes when prompted.

(or use "terraform apply --auto-approve" to skip confirmation)

5. **(Optional) Destroy the infrastructure**:

terraform destroy

Type yes when prompted.

(or use "terraform destroy --auto-approve" to skip confirmation)

## 📸 Example Diagram (Overview)

            ┌─────────────────────────────┐
            │           VPC               │
            │                             │
            │   ┌─────────────┐           │
            │   │ Public Subnet│────────┐ │
            │   └─────────────┘        │ │
            │        │ EC2 (public)    │ │
            │        │ Public IP       │ │
            │        ▼                 ▼ │
            │   ┌────────┐       ┌────────────┐
            │   │  IGW   │       │  NAT GW    │
            │   └────────┘       └────────────┘
            │                         ▲
            │   ┌─────────────┐       │
            │   │Private Subnet│◄─────┘
            │   └─────────────┘
            │        │ EC2 (private)
            │        │ No public IP
            └─────────────────────────────┘

# ⚠️ Notes

🔧 Modify provider.tf to set your desired AWS region.

🔧 Update values in terraform.tfvars to match your environment (especially key pairs, AMIs, and AZs).

⚠️ AMIs are region-specific: Ensure that ami_pub_ec2 and ami_pvt_ec2 values are valid in your AWS region.

💸 NAT Gateway and Elastic IP incur ongoing charges. Be mindful if you're working outside the AWS Free Tier.

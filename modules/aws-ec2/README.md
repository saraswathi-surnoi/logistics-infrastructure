
#  **Terraform EC2 Module**

This Terraform module creates an **AWS EC2 instance** with optional provisioning (copying a script and executing commands over SSH).
It supports custom AMI, instance types, IAM roles, metadata options, tagging, and post-creation automation.

---

##  **Features**

* Create EC2 instance with configurable parameters
* Enforce **IMDSv2** for security
* Root disk size configuration
* Supports custom IAM instance profile
* Optional deployment script (copied & executed using SSH)
* Input validation for instance types
* Outputs public & private IPs
* Fully modular – reusable for any environment

---

##  **Module Structure**

```
modules/
└── ec2/
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    └── README.md   <-- this file
```

---

##  **Usage Example**

```hcl
module "backend_ec2" {
  source = "../modules/ec2"

  ami_id        = "ami-123456"
  instance_type = "t3a.micro"
  subnet_id     = module.vpc.private_subnet_1
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  project     = "myapp"
  environment = "dev"
  component   = "backend"

  key_name = "devops-main-key"
  file_name = "/absolute/path/to/private-key.pem"
  user      = "ubuntu"

  script_file = "scripts/ec2-config.sh"
}
```

---

##  **Inputs**

| Variable                 | Type         | Default    | Description                                 |
| ------------------------ | ------------ | ---------- | ------------------------------------------- |
| `ami_id`                 | string       | —          | AMI ID for instance                         |
| `instance_type`          | string       | `t2.micro` | Validated instance types only               |
| `subnet_id`              | string       | ""         | Subnet to launch instance                   |
| `vpc_security_group_ids` | list(string) | —          | List of security groups                     |
| `project`                | string       | —          | Project name                                |
| `environment`            | string       | —          | Environment (dev/stage/prod)                |
| `component`              | string       | —          | Component name (backend, jenkins, db, etc.) |
| `volume_size`            | number       | 20         | Root volume size in GB                      |
| `iam_instance_profile`   | string       | ""         | IAM instance profile for EC2                |
| `monitoring`             | bool         | false      | Enable detailed monitoring                  |
| `key_name`               | string       | —          | AWS EC2 key pair name                       |
| `file_name`              | string       | —          | Path to PEM private key (local machine)     |
| `user`                   | string       | "ubuntu"   | SSH username                                |
| `script_file`            | string       | —          | Local script to upload and execute          |
| `ebs_optimized`          | bool         | true       | Enable EBS optimization                     |
| `common_tags`            | map(any)     | {}         | Additional tags                             |
| `ec2_tags`               | map(any)     | {}         | Custom EC2 tags                             |

---

## **Outputs**

| Output        | Description            |
| ------------- | ---------------------- |
| `instance_id` | EC2 Instance ID        |
| `public_ip`   | Public IP of instance  |
| `private_ip`  | Private IP of instance |

---

## **Provisioning Process**

If `script_file` is provided, the module will:

1. Copy the script from your local machine → `/tmp/config.sh`
2. Set execution permission (`chmod +x`)
3. Run the script on the instance

Provisioning uses:

```hcl
provisioner "file"
provisioner "remote-exec"
```

 **Important:**
Provisioners require the instance to have a **public IP** and SSH allowed from your machine.

---

## **Private Key Handling (PEM)**

The variable `file_name` must contain:

✔ The **private key file content**, not path
OR
✔ Use `file("path/to/key.pem")` from root module

Example (Linux/macOS):

```sh
terraform apply -var="file_name=$(cat ~/.ssh/devops-key.pem)"
```

Example (Windows PowerShell):

```sh
terraform apply -var="file_name=$(Get-Content C:\Keys\devkey.pem -Raw)"
```
---

## **Instance Type Validation**

Only allowed types:

```
t3a.micro, t3a.small, t3a.medium, t3a.large, t3a.xlarge, g4dn.xlarge, g4dn.2xlarge
```

If user selects invalid type → Terraform fails with a clear message.

---

## **Example Script File (`config.sh`)**

```
#!/bin/bash
sudo apt update -y
sudo apt install -y nginx
echo "Instance configured!" > /tmp/status.log
```

---
<img width="943" height="463" alt="image" src="https://github.com/user-attachments/assets/cd9989c4-e4f2-4340-84e1-787c7cc81d8c" />
# AWS Custom VPC & EC2 Nginx Web Server Deployment

This project demonstrates how to build a custom network architecture in AWS using Amazon VPC and deploy an Nginx web server on an Amazon Linux 2023 EC2 instance.

## Architecture Overview
- *VPC CIDR:* 150.60.40.0/22 (1,024 IP addresses)
- *Public Subnets:* 150.60.40.0/24, 150.60.41.0/24
- *Internet Gateway (IGW):* Attached to the VPC for external internet access
- *Route Table:* Configured with default route 0.0.0.0/0 pointing to the Internet Gateway
- *Compute:* Amazon Linux 2023 EC2 Instance (t2.micro / t3.micro)
- *Security Group:* Inbound rules allowing SSH (Port 22) and HTTP (Port 80)
- *Web Server:* Nginx installed and configured to serve custom HTML content

## Deployment Steps
1. *Create VPC:* Set up a VPC with IPv4 CIDR 150.60.40.0/22.
2. *Create Subnets:* Configured /24 subnets within the VPC range.
3. *Configure Internet Access:* Created an Internet Gateway, attached it to the VPC, and updated the public Route Table (0.0.0.0/0 -> igw-id).
4. *Launch EC2 Instance:* Launched an Amazon Linux 2023 instance in the public subnet with a public IP enabled.
5. *Install & Run Nginx:* Executed the shell script (setup-nginx.sh) to install, start, and enable Nginx.

## Verification
Accessed the public IP (http://<EC2-PUBLIC-IP>) in a web browser to confirm the Nginx welcome/custom page loaded successfully.
## Output Screenshot
![Nginx Output](Screenshot%202026-12-25%20004312.png)

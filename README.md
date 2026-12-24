# AWS Cloud & DevOps Automation Platform

<div align="center">

# AWS CLOUD & DEVOPS AUTOMATION PLATFORM

**An End-to-End Cloud Infrastructure and CI/CD Automation Project**

[![AWS](https://img.shields.io/badge/AWS-Cloud%20Platform-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)](https://aws.amazon.com/)
[![Jenkins](https://img.shields.io/badge/Jenkins-Deployment%20Success-D24939?style=for-the-badge&logo=jenkins&logoColor=white)](https://www.jenkins.io/)
[![Linux](https://img.shields.io/badge/Amazon%20Linux-2023-232F3E?style=for-the-badge&logo=linux&logoColor=white)](https://aws.amazon.com/linux/)
[![Apache](https://img.shields.io/badge/Apache-Web%20Server-D22128?style=for-the-badge&logo=apache&logoColor=white)](https://httpd.apache.org/)

[![EC2](https://img.shields.io/badge/EC2-Configured-orange?style=flat-square&logo=amazonec2)](https://aws.amazon.com/ec2/)
[![ALB](https://img.shields.io/badge/ALB-Active-success?style=flat-square)](https://aws.amazon.com/elasticloadbalancing/)
[![RDS](https://img.shields.io/badge/RDS-Available-success?style=flat-square&logo=amazonrds)](https://aws.amazon.com/rds/)
[![Pipeline](https://img.shields.io/badge/Jenkins%20Pipeline-Success-brightgreen?style=flat-square&logo=jenkins)](https://www.jenkins.io/)

</div>

---

## PROJECT OVERVIEW

The AWS Cloud & DevOps Automation Platform is an end-to-end cloud engineering portfolio project built using Amazon Web Services.

This project demonstrates practical implementation of cloud infrastructure, networking, web hosting, load balancing, database services, infrastructure automation, monitoring, and CI/CD deployment.

It also integrates Jenkins with AWS Systems Manager to automate dashboard deployment to an Amazon EC2 instance.

## TECHNOLOGY STACK

| Category | Technologies |
|---|---|
| Cloud Platform | Amazon Web Services |
| Operating System | Amazon Linux 2023 |
| Web Server | Apache HTTP Server |
| CI/CD | Jenkins, AWS CodePipeline, CodeBuild |
| Infrastructure as Code | AWS CloudFormation |
| Networking | VPC, Subnets, Route Tables, Internet Gateway |
| Compute | Amazon EC2, Auto Scaling |
| Storage | Amazon S3 |
| Database | Amazon RDS MySQL |
| Monitoring | CloudWatch, SNS |
| Automation | AWS Lambda, EventBridge |
| Security | IAM, Security Groups, Systems Manager |
| Source Control | GitHub |

## AWS INFRASTRUCTURE

| AWS Resource | Implementation Status |
|---|---|
| Amazon VPC | <img src="https://img.shields.io/badge/Created-success" /> |
| Public Subnets | <img src="https://img.shields.io/badge/2%20Created-success" /> |
| Private Subnets | <img src="https://img.shields.io/badge/2%20Created-success" /> |
| Internet Gateway | <img src="https://img.shields.io/badge/Attached-success" /> |
| Route Tables | <img src="https://img.shields.io/badge/Configured-success" /> |
| Security Groups | <img src="https://img.shields.io/badge/Configured-success" /> |
| Amazon EC2 | <img src="https://img.shields.io/badge/Running-success" /> |
| Apache Web Server | <img src="https://img.shields.io/badge/Running-success" /> |
| Application Load Balancer | <img src="https://img.shields.io/badge/Active-success" /> |
| Target Group | <img src="https://img.shields.io/badge/Healthy-success" /> |
| Auto Scaling Group | <img src="https://img.shields.io/badge/Configured-success" /> |
| Amazon S3 | <img src="https://img.shields.io/badge/Created-success" /> |
| CloudFormation | <img src="https://img.shields.io/badge/Stack%20Created-success" /> |
| Amazon RDS MySQL | <img src="https://img.shields.io/badge/Available-success" /> |

## CI/CD AUTOMATION

### 1. Jenkins Deployment Pipeline

<div align="center">

**GitHub → Jenkins → AWS CLI → AWS Systems Manager → EC2 → Apache**

![Jenkins](https://img.shields.io/badge/Jenkins-Automated%20Deployment-D24939?style=for-the-badge&logo=jenkins&logoColor=white)

</div>

Jenkins retrieves the project source code from GitHub, verifies the dashboard file, and sends a deployment command through AWS Systems Manager.

The updated dashboard is deployed to the Apache web server running on EC2.

**Deployment Result: SUCCESS**

### 2. AWS Native CI/CD

**GitHub → CodePipeline → CodeBuild → Deployment**

- CodeBuild build tested successfully.
- CodePipeline configured with GitHub integration.
- Deploy stage remains pending due to an AWS account subscription requirement.
- Jenkins-based deployment to EC2 successfully completed.

## MONITORING AND AUTOMATION

| AWS Service | Implementation |
|---|---|
| Amazon CloudWatch | EC2 CPU Alarm Configured |
| CPU Threshold | Above 70% for 5 Minutes |
| Amazon SNS | Email Subscription Confirmed |
| AWS CloudTrail | Event History Checked |
| AWS Lambda | Function Tested |
| Amazon EventBridge | Schedule Rule Configured, Currently Disabled |

## SECURITY CONFIGURATION

- IAM roles and permissions configured.
- Security Groups control network traffic.
- Public and private subnet separation.
- EC2 access through AWS Systems Manager.
- RDS database is not publicly accessible.
- HTTPS is not configured yet.
- No NAT Gateway configured.

## PROJECT ARCHITECTURE

<div align="center">

![AWS Architecture](https://img.shields.io/badge/Internet-232F3E?style=for-the-badge)
<br>↓
![Application Load Balancer](https://img.shields.io/badge/Application%20Load%20Balancer-FF9900?style=for-the-badge)
<br>↓
![Target Group](https://img.shields.io/badge/Target%20Group-146EB4?style=for-the-badge)
<br>↓
![Amazon EC2](https://img.shields.io/badge/Amazon%20EC2-FF9900?style=for-the-badge)
<br>↓
![Apache](https://img.shields.io/badge/Apache%20Web%20Server-D22128?style=for-the-badge)

</div>

The infrastructure is deployed inside a custom VPC across public and private subnets.

The Application Load Balancer distributes incoming HTTP traffic to the healthy EC2 web server.

## PROJECT HIGHLIGHTS

- Designed and configured AWS networking infrastructure.
- Hosted a web application using Amazon EC2 and Apache.
- Configured Application Load Balancer and Auto Scaling.
- Implemented Amazon S3 and RDS MySQL.
- Automated infrastructure provisioning using CloudFormation.
- Integrated Jenkins with GitHub and AWS Systems Manager.
- Implemented CloudWatch monitoring and SNS notifications.
- Tested AWS Lambda automation.

## PROJECT REPOSITORY

**GitHub:** [AWS Cloud & DevOps Automation Platform](https://github.com/shahla-cloud01/aws-cloud-devops-automation-platform)

---

<div align="center">

![AWS](https://img.shields.io/badge/BUILT%20WITH-AWS-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)
![DevOps](https://img.shields.io/badge/FOCUS-CLOUD%20%26%20DEVOPS-146EB4?style=for-the-badge)

**Cloud Infrastructure | Automation | CI/CD | Monitoring**

</div>

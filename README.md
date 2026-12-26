# AWS CLOUD & DEVOPS AUTOMATION PLATFORM

<div align="center">

# PINK CRYSTAL EDITION

![AWS](https://img.shields.io/badge/AMAZON_WEB_SERVICES-DB2777?style=for-the-badge&logo=amazonaws&logoColor=white)
![Cloud](https://img.shields.io/badge/CLOUD_ENGINEERING-EC4899?style=for-the-badge)
![DevOps](https://img.shields.io/badge/DEVOPS_AUTOMATION-A855F7?style=for-the-badge)
![Python](https://img.shields.io/badge/PYTHON_3.12-BE185D?style=for-the-badge&logo=python&logoColor=white)

### An End-to-End Cloud Infrastructure & DevOps Automation Project

**DESIGN · DEPLOY · AUTOMATE · MONITOR**

[Project Overview](#project-overview) · [Architecture](#architecture) · [Technology Stack](#technology-stack) · [Implementation](#implementation) · [Project Status](#project-status)

</div>

---

## PROJECT OVERVIEW

The **AWS Cloud & DevOps Automation Platform** is a hands-on cloud engineering project designed to demonstrate practical AWS infrastructure implementation, CI/CD deployment, database integration, automated monitoring, and cloud operations.

The platform combines AWS services with Linux, Jenkins, GitHub, Python, Boto3, and AWS Systems Manager to demonstrate real-world Cloud and DevOps workflows.

### CORE CAPABILITIES

| CLOUD INFRASTRUCTURE | CI/CD AUTOMATION |
|---|---|
| Custom VPC and Subnets | GitHub Integration |
| EC2 and Apache Hosting | Jenkins Deployment |
| Application Load Balancer | AWS CodeBuild |
| Auto Scaling Configuration | AWS Systems Manager |

| DATABASE & STORAGE | MONITORING & AUTOMATION |
|---|---|
| Amazon RDS MySQL | Amazon CloudWatch |
| Amazon S3 | Amazon SNS |
| AWS CloudFormation | AWS Lambda |
| Database Connectivity | Amazon EventBridge |

---

## TECHNOLOGY STACK

<div align="center">

![AWS](https://img.shields.io/badge/AWS-EC4899?style=flat-square&logo=amazonaws&logoColor=white)
![Linux](https://img.shields.io/badge/LINUX-D9468C?style=flat-square&logo=linux&logoColor=white)
![Apache](https://img.shields.io/badge/APACHE-DB2777?style=flat-square&logo=apache&logoColor=white)
![Python](https://img.shields.io/badge/PYTHON-A855F7?style=flat-square&logo=python&logoColor=white)
![Jenkins](https://img.shields.io/badge/JENKINS-EC4899?style=flat-square&logo=jenkins&logoColor=white)
![GitHub](https://img.shields.io/badge/GITHUB-831843?style=flat-square&logo=github&logoColor=white)
![MySQL](https://img.shields.io/badge/MYSQL-BE185D?style=flat-square&logo=mysql&logoColor=white)
![CloudFormation](https://img.shields.io/badge/CLOUDFORMATION-C026D3?style=flat-square&logo=amazonaws&logoColor=white)

</div>

| CATEGORY | TECHNOLOGIES |
|---|---|
| Cloud Platform | Amazon Web Services |
| Networking | VPC, Subnets, Internet Gateway, Route Tables |
| Compute | EC2, Auto Scaling |
| Web Hosting | Apache HTTP Server |
| Load Balancing | Application Load Balancer |
| Database | Amazon RDS MySQL |
| Storage | Amazon S3 |
| Infrastructure as Code | AWS CloudFormation |
| CI/CD | Jenkins, CodePipeline, CodeBuild |
| Deployment | AWS Systems Manager |
| Automation | Lambda, EventBridge, Python, Boto3 |
| Monitoring | CloudWatch, SNS |
| Version Control | GitHub |
| Security | IAM, Security Groups |

---

## ARCHITECTURE

**AWS Region:** `ap-south-1` – Mumbai

**VPC CIDR:** `10.20.0.0/16`

The infrastructure uses a custom VPC with public and private subnet separation.

### ARCHITECTURE WORKFLOW

```mermaid
flowchart TD
    A[Internet] --> B[Application Load Balancer]
    B --> C[Target Group]
    C --> D[EC2 Instance]
    D --> E[Apache Web Server]
    D --> F[Amazon RDS MySQL]

    G[GitHub] --> H[Jenkins]
    H --> I[AWS Systems Manager]
    I --> D

    G --> J[AWS CodePipeline]
    J --> K[AWS CodeBuild]

    L[Amazon EventBridge] --> M[AWS Lambda]
    M --> N[EC2 Status Check]
    N --> O[CloudWatch Logs]

    P[CloudWatch Alarm] --> Q[Amazon SNS]

    R[AWS CloudFormation] --> S[Amazon S3]
```

### NETWORK INFRASTRUCTURE

| RESOURCE | CONFIGURATION |
|---|---|
| VPC | `prod-cloud-platform-vpc` |
| CIDR | `10.20.0.0/16` |
| Public Subnets | 2 |
| Private Subnets | 2 |
| Internet Gateway | Configured |
| Route Tables | Configured |
| Security Groups | Configured |
| Region | Mumbai |

---

## IMPLEMENTATION

### 01 — CLOUD NETWORKING

![Networking](https://img.shields.io/badge/NETWORKING-EC4899?style=flat-square)

- Created a custom AWS VPC.
- Configured two public and two private subnets.
- Configured Internet Gateway and route tables.
- Implemented security groups for web, application, and database tiers.

### 02 — COMPUTE & WEB HOSTING

![Implemented](https://img.shields.io/badge/IMPLEMENTED-DB2777?style=flat-square)

- Launched Amazon EC2 instance.
- Configured Amazon Linux 2023.
- Installed and configured Apache HTTP Server.
- Hosted the CloudOps dashboard.
- Verified web server availability.

### 03 — LOAD BALANCING & SCALING

![Verified](https://img.shields.io/badge/VERIFIED-A855F7?style=flat-square)

- Created Application Load Balancer.
- Configured Target Group.
- Verified healthy target status.
- Configured Auto Scaling Group.

### 04 — DATABASE INTEGRATION

![Tested](https://img.shields.io/badge/TESTED-EC4899?style=flat-square)

- Created Amazon RDS MySQL database.
- Configured database security group.
- Verified EC2-to-RDS connectivity.
- Created `cloudops_app` database.
- Created `project_status` table.
- Inserted and retrieved test records successfully.

### 05 — STORAGE & CLOUDFORMATION

![Implemented](https://img.shields.io/badge/IMPLEMENTED-BE185D?style=flat-square)

- Created S3 bucket `cloudops-project-storage-2026`.
- Created project documentation folder.
- Deployed S3 storage stack using CloudFormation.
- Verified stack status: `CREATE_COMPLETE`.

### 06 — CI/CD & DEPLOYMENT

![Jenkins Success](https://img.shields.io/badge/JENKINS_DEPLOYMENT-SUCCESS-DB2777?style=flat-square&logo=jenkins&logoColor=white)

**Jenkins Workflow**

`GitHub → Jenkins → AWS Systems Manager → EC2`

- Integrated GitHub with Jenkins.
- Configured AWS credentials securely.
- Configured SSM-based deployment.
- Executed Jenkins deployment successfully.

**AWS CodePipeline Workflow**

`GitHub → CodePipeline → CodeBuild`

- Source stage successful.
- Build stage successful.
- Latest pipeline execution successful.
- Deploy stage not configured.

### 07 — MONITORING & ALERTING

![Configured](https://img.shields.io/badge/CONFIGURED-EC4899?style=flat-square)

**Amazon CloudWatch**

- EC2 CPU utilization alarm configured.
- Threshold: Above 70%.
- Evaluation period: 5 minutes.
- Latest observed state: OK.

**Amazon SNS**

- Created `cloudops-alerts` topic.
- Confirmed email subscription.
- Configured alarm notifications.

**AWS CloudTrail**

- Reviewed Event History for AWS account activity.

### 08 — AUTOMATED EC2 MONITORING

![Automation Verified](https://img.shields.io/badge/AUTOMATION_VERIFIED-A855F7?style=flat-square)

Implemented scheduled EC2 monitoring using AWS Lambda and Amazon EventBridge.

**Automation Workflow**

`EventBridge → Lambda → EC2 → CloudWatch Logs`

**Lambda Function:** `cloudops-automation-function`

- Python 3.12 runtime.
- Boto3 integration.
- Uses EC2 `DescribeInstances` API.
- Retrieves instance ID, state, private IP, and public IP.
- IAM permission configured for `ec2:DescribeInstances`.

**EventBridge Rule:** `cloudops-automation-schedule`

- Schedule: Every 5 minutes.
- Status: Enabled.
- Automatically triggers the Lambda function.

**VERIFIED OUTPUT**

```json
{
  "instance_id": "i-0a6257b2815890879",
  "status": "running",
  "private_ip": "10.20.1.145",
  "public_ip": "3.6.104.123"
}
```

CloudWatch Logs confirmed successful scheduled executions.

The automation performs read-only instance monitoring and does not stop or restart EC2.

---

## SECURITY IMPLEMENTATION

- IAM roles and permissions.
- Security Group-based access control.
- Public and private subnet separation.
- AWS Systems Manager for EC2 management.
- RDS database not publicly accessible.
- Database access restricted through security groups.
- Lambda permissions limited to required EC2 status checks.

---

## PROJECT STATUS

| AWS COMPONENT | STATUS |
|---|---|
| VPC & Networking | Implemented |
| Public & Private Subnets | Implemented |
| EC2 & Apache | Running |
| Application Load Balancer | Healthy |
| Auto Scaling Group | Configured |
| RDS MySQL | Available & Tested |
| S3 Storage | Created |
| CloudFormation S3 Stack | Successful |
| Jenkins Deployment | Successful |
| AWS CodeBuild | Successful |
| CodePipeline Source & Build | Successful |
| CloudWatch Alarm | Configured |
| SNS Notifications | Confirmed |
| Lambda Monitoring | Tested |
| EventBridge Automation | Enabled & Verified |
| CloudWatch Automation Logs | Verified |
| CodePipeline Deploy Stage | Not Configured |
| Full Infrastructure CloudFormation | Not Implemented |
| HTTPS | Not Configured |

---

## PROJECT HIGHLIGHTS

- Designed and implemented custom AWS cloud networking.
- Hosted a web dashboard using EC2 and Apache.
- Configured load balancing and Auto Scaling.
- Integrated Amazon RDS MySQL with EC2.
- Implemented Jenkins-based deployment using AWS Systems Manager.
- Configured AWS CodePipeline and CodeBuild.
- Implemented monitoring with CloudWatch and SNS.
- Developed scheduled EC2 monitoring using Lambda and EventBridge.
- Verified automated execution through CloudWatch Logs.
- Applied IAM and Security Group-based access control.

---

## REPOSITORY STRUCTURE

```text
aws-cloud-devops-automation-platform/
│
├── application/
├── ci-cd/
├── deployment/
├── docs/
│   └── screenshots/
├── infrastructure/
├── monitoring/
├── scripts/
│
├── Jenkinsfile
├── buildspec.yml
├── appspec.yml
└── README.md
```

---

## DOCUMENTATION & EVIDENCE

Implementation screenshots are maintained in:

`docs/screenshots/`

Evidence includes:

- AWS VPC and networking.
- EC2 and Apache dashboard.
- Load Balancer and Target Group.
- RDS database verification.
- Jenkins deployment success.
- CodeBuild and CodePipeline.
- CloudWatch alarms.
- Lambda execution results.
- EventBridge scheduled automation.
- CloudWatch execution logs.

---

## CONCLUSION

The **AWS Cloud & DevOps Automation Platform** demonstrates practical cloud engineering skills through infrastructure deployment, networking, web hosting, database integration, CI/CD workflows, security, monitoring, and scheduled automation.

This project provides hands-on experience with AWS cloud services, Linux administration, Jenkins, Python automation, IAM, and cloud operations.

<div align="center">

### CLOUD ENGINEERING | DEVOPS | AUTOMATION

![AWS](https://img.shields.io/badge/BUILT_WITH-AWS-DB2777?style=for-the-badge&logo=amazonaws&logoColor=white)
![DevOps](https://img.shields.io/badge/FOCUS-DEVOPS-A855F7?style=for-the-badge)
![Automation](https://img.shields.io/badge/FOCUS-AUTOMATION-EC4899?style=for-the-badge)

**Repository:** [aws-cloud-devops-automation-platform](https://github.com/shahla-cloud01/aws-cloud-devops-automation-platform)

</div>

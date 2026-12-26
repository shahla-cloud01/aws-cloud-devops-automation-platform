# AWS CLOUD & DEVOPS AUTOMATION PLATFORM

<div align="center">

![AWS](https://img.shields.io/badge/AMAZON_WEB_SERVICES-232F3E?style=for-the-badge&logo=amazonaws&logoColor=FF9900)
![Cloud](https://img.shields.io/badge/CLOUD_ENGINEERING-2563EB?style=for-the-badge)
![DevOps](https://img.shields.io/badge/DEVOPS_AUTOMATION-6D28D9?style=for-the-badge)
![Python](https://img.shields.io/badge/PYTHON_3.12-3776AB?style=for-the-badge&logo=python&logoColor=white)

### An End-to-End Cloud Infrastructure & DevOps Automation Project

**Design. Deploy. Automate. Monitor.**

[Project Overview](#project-overview) · [Architecture](#architecture) · [Technologies](#technology-stack) · [Implementation](#implementation) · [Project Status](#project-status)

</div>

---

## PROJECT OVERVIEW

The **AWS Cloud & DevOps Automation Platform** is a hands-on cloud engineering project designed to demonstrate practical AWS infrastructure implementation, CI/CD deployment, database integration, automated monitoring, and cloud operations.

The platform combines AWS services with Linux, Jenkins, GitHub, Python, Boto3, and AWS Systems Manager to demonstrate real-world Cloud and DevOps workflows.

### Core Capabilities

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

![AWS](https://img.shields.io/badge/AWS-FF9900?style=flat-square&logo=amazonaws&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=flat-square&logo=linux&logoColor=black)
![Apache](https://img.shields.io/badge/Apache-D22128?style=flat-square&logo=apache&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)
![Jenkins](https://img.shields.io/badge/Jenkins-D24939?style=flat-square&logo=jenkins&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-181717?style=flat-square&logo=github&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![CloudFormation](https://img.shields.io/badge/CloudFormation-FF4F8B?style=flat-square&logo=amazonaws&logoColor=white)

</div>

| Category | Technologies |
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

### Architecture Workflow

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

### Network Infrastructure

| Resource | Configuration |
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

<badge>NETWORKING</badge>

- Created a custom AWS VPC.
- Configured two public and two private subnets.
- Configured Internet Gateway and route tables.
- Implemented security groups for web, application, and database tiers.

### 02 — COMPUTE & WEB HOSTING

<badge color="success">IMPLEMENTED</badge>

- Launched Amazon EC2 instance.
- Configured Amazon Linux 2023.
- Installed and configured Apache HTTP Server.
- Hosted the CloudOps dashboard.
- Verified web server availability.

### 03 — LOAD BALANCING & SCALING

<badge color="success">VERIFIED</badge>

- Created Application Load Balancer.
- Configured Target Group.
- Verified healthy target status.
- Configured Auto Scaling Group.

### 04 — DATABASE INTEGRATION

<badge color="success">TESTED</badge>

- Created Amazon RDS MySQL database.
- Configured database security group.
- Verified EC2-to-RDS connectivity.
- Created `cloudops_app` database.
- Created `project_status` table.
- Inserted and retrieved test records successfully.

### 05 — STORAGE & CLOUDFORMATION

<badge color="success">IMPLEMENTED</badge>

- Created S3 bucket `cloudops-project-storage-2026`.
- Created project documentation folder.
- Deployed S3 storage stack using CloudFormation.
- Verified stack status: `CREATE_COMPLETE`.

### 06 — CI/CD & DEPLOYMENT

<badge color="success">JENKINS DEPLOYMENT SUCCESS</badge>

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

<badge color="success">CONFIGURED</badge>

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

<badge color="success">AUTOMATION VERIFIED</badge>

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

**Verified Output**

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

| AWS Component | Status |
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

![AWS](https://img.shields.io/badge/BUILT_WITH-AWS-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)
![DevOps](https://img.shields.io/badge/FOCUS-DEVOPS-6D28D9?style=for-the-badge)
![Automation](https://img.shields.io/badge/FOCUS-AUTOMATION-0891B2?style=for-the-badge)

**Repository:** [aws-cloud-devops-automation-platform](https://github.com/shahla-cloud01/aws-cloud-devops-automation-platform)

</div>

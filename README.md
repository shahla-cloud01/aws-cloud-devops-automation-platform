 
# AWS Cloud & DevOps Automation Platform

<div align="center">

# AWS CLOUD & DEVOPS AUTOMATION PLATFORM

**An End-to-End Cloud Infrastructure and CI/CD Automation Project**

[![AWS](https://img.shields.io/badge/AWS-Cloud%20Platform-FF9900?style=for-the-badge&logo=amazonaws&logoColor=white)](https://aws.amazon.com/)
[![Jenkins](https://img.shields.io/badge/Jenkins-Deployment%20Success-D24939?style=for-the-badge&logo=jenkins&logoColor=white)](https://www.jenkins.io/)
[![Linux](https://img.shields.io/badge/Amazon%20Linux-2023-232F3E?style=for-the-badge&logo=linux&logoColor=white)](https://aws.amazon.com/linux/)
[![Apache](https://img.shields.io/badge/Apache-Web%20Server-D22128?style=for-the-badge&logo=apache&logoColor=white)](https://httpd.apache.org/)

[![EC2](https://img.shields.io/badge/EC2-Running-success?style=flat-square&logo=amazonec2)](https://aws.amazon.com/ec2/)
[![ALB](https://img.shields.io/badge/ALB-Active-success?style=flat-square)](https://aws.amazon.com/elasticloadbalancing/)
[![RDS](https://img.shields.io/badge/RDS-Available-success?style=flat-square&logo=amazonrds)](https://aws.amazon.com/rds/)
[![Jenkins](https://img.shields.io/badge/Jenkins%20Deployment-Success-brightgreen?style=flat-square&logo=jenkins)](https://www.jenkins.io/)
[![CodeBuild](https://img.shields.io/badge/CodeBuild-Success-success?style=flat-square)](https://aws.amazon.com/codebuild/)

</div>

---

## PROJECT OVERVIEW

The AWS Cloud & DevOps Automation Platform is an end-to-end cloud engineering portfolio project built using Amazon Web Services.

This project demonstrates practical implementation of cloud infrastructure, networking, web hosting, load balancing, database services, infrastructure automation, monitoring, and CI/CD deployment.

It integrates Jenkins with AWS Systems Manager to automate deployment of a web dashboard to an Amazon EC2 instance.

The project also uses AWS CodePipeline and CodeBuild for source integration and build automation.

## TECHNOLOGY STACK

| Category | Technologies |
|---|---|
| Cloud Platform | Amazon Web Services |
| Operating System | Amazon Linux 2023 |
| Web Server | Apache HTTP Server |
| CI/CD | Jenkins, AWS CodePipeline, AWS CodeBuild |
| Infrastructure as Code | AWS CloudFormation |
| Networking | VPC, Subnets, Route Tables, Internet Gateway |
| Compute | Amazon EC2, Auto Scaling |
| Load Balancing | Application Load Balancer |
| Storage | Amazon S3 |
| Database | Amazon RDS MySQL |
| Monitoring | Amazon CloudWatch, Amazon SNS |
| Automation | AWS Lambda, Amazon EventBridge |
| Security | IAM, Security Groups, AWS Systems Manager |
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
| AWS CloudFormation | <img src="https://img.shields.io/badge/CREATE_COMPLETE-success" /> |
| Amazon RDS MySQL | <img src="https://img.shields.io/badge/Available-success" /> |

### Infrastructure Details

- AWS Region: `ap-south-1` (Mumbai)
- VPC CIDR: `10.20.0.0/16`
- Public Subnets: 2
- Private Subnets: 2
- EC2 Instance Type: `t3.micro`
- Operating System: Amazon Linux 2023
- Web Server: Apache HTTP Server
- Database Engine: MySQL Community
- RDS Instance: `db.t4g.micro`

## WEB HOSTING AND LOAD BALANCING

The web application is hosted on an Amazon EC2 instance running Apache HTTP Server.

The Application Load Balancer distributes incoming HTTP traffic to the registered EC2 target.

**Verified Components:**

- EC2 instance running successfully.
- Apache web server active.
- Application Load Balancer active.
- Target Group health status: Healthy.
- Auto Scaling Group at desired capacity.

**Web Dashboard:** [Open Project Dashboard](http://3.6.104.123/dashboard.html)

**Application Load Balancer:** `cloudops-web-alb`

## CI/CD AUTOMATION

### 1. Jenkins Deployment Pipeline

<div align="center">

**GitHub → Jenkins → AWS CLI → AWS Systems Manager → EC2 → Apache**

![Jenkins](https://img.shields.io/badge/Jenkins-Automated%20Deployment-D24939?style=for-the-badge&logo=jenkins&logoColor=white)

</div>

Jenkins retrieves the project source code from GitHub, verifies the dashboard files, and executes the deployment process through AWS Systems Manager.

The dashboard is deployed to the Apache web server running on the EC2 instance.

**Deployment Result: SUCCESS**

### 2. AWS Native CI/CD

**GitHub → AWS CodePipeline → AWS CodeBuild**

- GitHub source integration configured.
- CodeBuild build completed successfully.
- Latest CodePipeline execution: Succeeded.
- Source stage completed successfully.
- Build stage completed successfully.
- Deploy stage is not configured yet.

Jenkins deployment to EC2 has been completed successfully through AWS Systems Manager.

## STORAGE AND DATABASE

### Amazon S3

- S3 bucket created: `cloudops-project-storage-2026`
- Project documentation folder created.
- README documentation uploaded successfully.

### Amazon RDS MySQL

- Database identifier: `cloudops-mysql-db`
- Engine: MySQL Community
- Instance class: `db.t4g.micro`
- Availability Zone: `ap-south-1b`
- Status: Available
- Public accessibility: Disabled
- Database port: `3306`

The RDS security group allows MySQL traffic from the configured application-tier security group.

**Note:** Database authentication and actual application-tier connectivity have not yet been verified.

## MONITORING AND AUTOMATION

| AWS Service | Implementation |
|---|---|
| Amazon CloudWatch | EC2 CPU Alarm Configured |
| CPU Threshold | Above 70% for 5 Minutes |
| CloudWatch Alarm | State: OK |
| Amazon SNS | Email Subscription Confirmed |
| AWS CloudTrail | Event History Checked |
| AWS Lambda | Function Test Successful |
| Amazon EventBridge | Schedule Rule Created, Currently Disabled |

The CloudWatch alarm monitors EC2 CPU utilization and SNS is configured for email notifications.

The Lambda function was tested successfully. The EventBridge schedule is currently disabled.

## SECURITY CONFIGURATION

- IAM roles and permissions configured.
- Security Groups control inbound and outbound network traffic.
- Public and private subnet separation implemented.
- EC2 access through AWS Systems Manager.
- RDS database is not publicly accessible.
- Database security group restricts MySQL access to the application-tier security group.
- HTTPS is not configured yet.
- NAT Gateway is not configured.

## PROJECT ARCHITECTURE

```mermaid
flowchart TD
    A[Internet] --> B[Application Load Balancer]
    B --> C[Target Group]
    C --> D[Amazon EC2]
    D --> E[Apache Web Server]

    subgraph VPC["AWS VPC - 10.20.0.0/16"]
        subgraph Public["Public Subnets"]
            B
            C
            D
        end

        subgraph Private["Private Subnets"]
            F[Amazon RDS MySQL]
        end
    end

    G[GitHub] --> H[Jenkins]
    H --> I[AWS CLI]
    I --> J[AWS Systems Manager]
    J --> D

    G --> K[AWS CodePipeline]
    K --> L[AWS CodeBuild]

    M[Amazon CloudWatch] --> N[Amazon SNS]
    O[AWS Lambda]
    P[Amazon EventBridge - Disabled]
    P -.-> O
```

The infrastructure is deployed inside a custom VPC with public and private subnets.

The Application Load Balancer distributes incoming HTTP traffic to the healthy EC2 web server.

Jenkins uses AWS Systems Manager to automate the EC2 deployment process.

The RDS database is configured in the private network environment.

## PROJECT HIGHLIGHTS

- Designed and configured AWS networking infrastructure.
- Created public and private subnets.
- Hosted a web application using Amazon EC2 and Apache.
- Configured Application Load Balancer and Auto Scaling.
- Implemented Amazon S3 and Amazon RDS MySQL.
- Automated infrastructure provisioning using CloudFormation.
- Integrated Jenkins with GitHub and AWS Systems Manager.
- Configured AWS CodePipeline and CodeBuild.
- Implemented CloudWatch monitoring and SNS notifications.
- Tested AWS Lambda automation.
- Configured IAM roles and security groups.

## PROJECT SCREENSHOTS

Implementation screenshots and deployment evidence are available in:

[`docs/screenshots/`](docs/screenshots/)

## PROJECT REPOSITORY

**GitHub Repository:** [AWS Cloud & DevOps Automation Platform](https://github.com/shahla-cloud01/aws-cloud-devops-automation-platform)

## CURRENT PROJECT STATUS

| Component | Status |
|---|---|
| AWS Infrastructure | Implemented |
| EC2 Web Hosting | Running |
| Load Balancer | Healthy |
| Jenkins Deployment | Successful |
| CodeBuild | Successful |
| CodePipeline Source and Build | Successful |
| S3 Storage | Created |
| RDS MySQL | Available |
| CloudWatch and SNS | Configured |
| Lambda Testing | Successful |
| CodePipeline Deploy Stage | Not Configured |
| HTTPS | Not Configured |
| RDS Application Connectivity | Not Yet Verified |

---

<div align="center">

**AWS CLOUD & DEVOPS AUTOMATION PLATFORM**

*Built to demonstrate practical cloud engineering and DevOps skills.*

</div>

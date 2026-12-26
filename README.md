# AWS Cloud & DevOps Automation Platform

**An End-to-End AWS Cloud Infrastructure, CI/CD and Automation Project**

![AWS](https://img.shields.io/badge/Cloud-AWS-orange)
![Linux](https://img.shields.io/badge/OS-Amazon%20Linux%202023-blue)
![Python](https://img.shields.io/badge/Automation-Python%203.12-yellow)
![Jenkins](https://img.shields.io/badge/CI%2FCD-Jenkins-red)
![Status](https://img.shields.io/badge/Project-Implemented-success)

---

## 1. Project Overview

The AWS Cloud & DevOps Automation Platform is a hands-on cloud engineering project built using Amazon Web Services.

The project demonstrates the implementation of cloud networking, compute infrastructure, web hosting, load balancing, database integration, CI/CD automation, monitoring, and scheduled server-status checks.

It combines AWS services with Jenkins, GitHub, Python, Boto3, and AWS Systems Manager to demonstrate practical Cloud and DevOps engineering workflows.

## 2. Technology Stack

| Category | Technologies |
|---|---|
| Cloud Platform | Amazon Web Services |
| Operating System | Amazon Linux 2023 |
| Web Server | Apache HTTP Server |
| Networking | VPC, Subnets, Route Tables, Internet Gateway |
| Compute | Amazon EC2, Auto Scaling |
| Load Balancing | Application Load Balancer |
| Database | Amazon RDS MySQL |
| Storage | Amazon S3 |
| Infrastructure as Code | AWS CloudFormation |
| CI/CD | Jenkins, AWS CodePipeline, AWS CodeBuild |
| Deployment | AWS Systems Manager (SSM) |
| Automation | AWS Lambda, Amazon EventBridge, Python, Boto3 |
| Monitoring | Amazon CloudWatch, Amazon SNS |
| Security | AWS IAM, Security Groups |
| Source Control | GitHub |

## 3. AWS Infrastructure

**AWS Region:** Asia Pacific (Mumbai) – `ap-south-1`

**VPC CIDR:** `10.20.0.0/16`

The project uses a custom VPC with public and private subnet separation.

| AWS Resource | Implementation |
|---|---|
| Amazon VPC | Created |
| Public Subnets | 2 Created |
| Private Subnets | 2 Created |
| Internet Gateway | Configured |
| Route Tables | Configured |
| Security Groups | Configured |
| Amazon EC2 | Running |
| Apache Web Server | Active |
| Application Load Balancer | Active |
| Target Group | Healthy |
| Auto Scaling Group | Configured |
| Amazon RDS MySQL | Available |
| Amazon S3 | Created |
| AWS CloudFormation | S3 stack deployed |

### Infrastructure Details

- EC2 instance type: `t3.micro`
- Operating system: Amazon Linux 2023
- Web server: Apache HTTP Server
- RDS engine: MySQL Community
- RDS instance class: `db.t4g.micro`
- Database port: `3306`

## 4. Web Hosting and Load Balancing

The web dashboard is hosted on an Amazon EC2 instance running Apache HTTP Server.

An Application Load Balancer distributes incoming HTTP requests to the registered EC2 target.

**Verified components:**
- EC2 instance running successfully.
- Apache HTTP Server active.
- Application Load Balancer active.
- Target Group health check successful.
- Auto Scaling Group configured.

## 5. Database Integration – Amazon RDS

An Amazon RDS MySQL database was created in the AWS environment.

**Database configuration:**
- Database identifier: `cloudops-mysql-db`
- Engine: MySQL Community
- Instance class: `db.t4g.micro`
- Port: `3306`
- Public accessibility: Disabled

**Database verification:**
- EC2-to-RDS network connectivity tested successfully.
- MySQL authentication completed.
- Database `cloudops_app` created.
- Table `project_status` created.
- Test record inserted and retrieved successfully.

The database is not publicly accessible. Access is restricted through security group configuration.

## 6. CI/CD Automation

### Jenkins Deployment

**Deployment workflow:**

GitHub → Jenkins → AWS Systems Manager → EC2 → Apache

Jenkins retrieves the project source, verifies deployment files, and executes the deployment process through AWS Systems Manager.

**Deployment result: SUCCESS**

### AWS Native CI/CD

**Build workflow:**

GitHub → AWS CodePipeline → AWS CodeBuild

- GitHub source integration configured.
- CodeBuild completed successfully.
- CodePipeline Source stage successful.
- CodePipeline Build stage successful.
- Latest pipeline execution succeeded.
- CodePipeline Deploy stage is not configured.

Jenkins with AWS Systems Manager is used for the verified EC2 deployment.

## 7. Storage and Infrastructure as Code

### Amazon S3

- Bucket: `cloudops-project-storage-2026`
- Project documentation folder created.
- README documentation uploaded.

### AWS CloudFormation

- Stack: `cloudops-storage-stack`
- Stack status: `CREATE_COMPLETE`
- S3 storage resource provisioned through CloudFormation.

Note: CloudFormation has been implemented for the S3 storage stack. The entire AWS infrastructure is not yet provisioned through a single CloudFormation template.

## 8. Monitoring and Alerting

### Amazon CloudWatch

- EC2 CPU utilization alarm configured.
- Alarm threshold: Above 70%.
- Evaluation period: 5 minutes.
- Alarm name: `cloudops-ec2-cpu-high-alarm`
- Latest observed alarm state: OK.

### Amazon SNS

- SNS topic: `cloudops-alerts`
- Email subscription confirmed.
- Configured for CloudWatch alarm notifications.

### AWS CloudTrail

CloudTrail Event History was reviewed to inspect AWS account activity.

## 9. Automated EC2 Monitoring – Lambda and EventBridge

A scheduled EC2 monitoring automation was implemented using AWS Lambda, Amazon EventBridge, and Python Boto3.

**Automation workflow:**

Amazon EventBridge → AWS Lambda → Amazon EC2 → Amazon CloudWatch Logs

### AWS Lambda

Function: `cloudops-automation-function`

Runtime: Python 3.12

The Lambda function uses Boto3 and the EC2 `DescribeInstances` API to retrieve:

- EC2 Instance ID
- Instance State
- Private IP Address
- Public IP Address

### IAM Permissions

The Lambda execution role has the required `ec2:DescribeInstances` permission and CloudWatch logging permissions.

### Amazon EventBridge

Rule: `cloudops-automation-schedule`

Schedule: Every 5 minutes

Status: Enabled

EventBridge automatically invokes the Lambda function on the configured schedule.

### CloudWatch Logs Verification

The Lambda function was tested successfully.

Automatic scheduled executions were also verified through CloudWatch Logs.

Example monitoring output:

```json
{
  "instance_id": "i-0a6257b2815890879",
  "status": "running",
  "private_ip": "10.20.1.145",
  "public_ip": "3.6.104.123"
}
```

This automation performs read-only EC2 status checks. It does not stop or restart the instance.

## 10. Security Configuration

- IAM roles and permissions configured.
- Security Groups control network access.
- Public and private subnet separation implemented.
- EC2 management through AWS Systems Manager.
- RDS database is not publicly accessible.
- MySQL access restricted through the database security group.
- Lambda permissions restricted to the required EC2 status-check action.

**Current limitations:**
- HTTPS is not configured.
- NAT Gateway is not configured.
- Full infrastructure CloudFormation automation is not implemented.

## 11. Project Architecture

```mermaid
flowchart TD
    A[Internet] --> B[Application Load Balancer]
    B --> C[Target Group]
    C --> D[Amazon EC2]
    D --> E[Apache Web Server]

    subgraph AWS["AWS Cloud - ap-south-1"]
        subgraph VPC["Custom VPC - 10.20.0.0/16"]
            subgraph PUB["Public Subnets"]
                B
                C
                D
            end
            subgraph PRIV["Private Subnets"]
                F[Amazon RDS MySQL]
            end
        end

        G[Amazon S3]
        H[AWS CloudFormation]
        I[Amazon CloudWatch]
        J[Amazon SNS]
        K[Amazon EventBridge]
        L[AWS Lambda]
    end

    H --> G
    K --> L
    L --> D
    L --> I
    I --> J

    M[GitHub] --> N[Jenkins]
    N --> O[AWS Systems Manager]
    O --> D

    M --> P[AWS CodePipeline]
    P --> Q[AWS CodeBuild]
```

## 12. Project Highlights

- Designed and configured custom AWS networking infrastructure.
- Created public and private subnets.
- Hosted a web dashboard using EC2 and Apache.
- Configured Application Load Balancer and Auto Scaling.
- Created and verified an Amazon RDS MySQL database.
- Implemented S3 storage and CloudFormation.
- Integrated Jenkins with GitHub and AWS Systems Manager.
- Configured AWS CodePipeline and CodeBuild.
- Implemented CloudWatch monitoring and SNS notifications.
- Developed scheduled EC2 monitoring using Lambda and EventBridge.
- Verified automatic Lambda executions through CloudWatch Logs.
- Configured IAM roles and Security Groups.

## 13. Project Screenshots

Implementation evidence is available in:

`docs/screenshots/`

Screenshots include infrastructure configuration, web dashboard, Jenkins deployment, AWS service verification, and monitoring results.

## 14. Repository Structure

```text
aws-cloud-devops-automation-platform/
│
├── application/
│   └── src/
│
├── ci-cd/
│
├── deployment/
│
├── docs/
│   └── screenshots/
│
├── infrastructure/
│   └── cloudformation/
│
├── monitoring/
│
├── scripts/
│
├── Jenkinsfile
├── buildspec.yml
├── appspec.yml
├── dashboard-updated.html
└── README.md
```

## 15. Current Project Status

| Component | Status |
|---|---|
| AWS Networking | Implemented |
| EC2 and Apache | Running |
| Application Load Balancer | Healthy |
| Auto Scaling Group | Configured |
| RDS MySQL | Available and Tested |
| S3 Storage | Created |
| CloudFormation S3 Stack | Successful |
| Jenkins Deployment | Successful |
| AWS CodeBuild | Successful |
| CodePipeline Source and Build | Successful |
| CloudWatch Alarm | Configured |
| SNS Notifications | Confirmed |
| Lambda EC2 Monitoring | Successfully Tested |
| EventBridge Scheduled Automation | Enabled and Verified |
| CloudWatch Automation Logs | Verified |
| CodePipeline Deploy Stage | Not Configured |
| Full Infrastructure CloudFormation | Not Implemented |
| HTTPS | Not Configured |

## 16. Conclusion

The AWS Cloud & DevOps Automation Platform demonstrates practical implementation of cloud infrastructure, web hosting, database integration, CI/CD deployment, monitoring, and scheduled automation using AWS services.

This project provided hands-on experience with AWS networking, Linux administration, Jenkins deployment, IAM permissions, database connectivity, Python automation, and cloud monitoring.

---

**Project:** AWS Cloud & DevOps Automation Platform

**Repository:** https://github.com/shahla-cloud01/aws-cloud-devops-automation-platform

**Built to demonstrate practical AWS Cloud and DevOps engineering skills.**

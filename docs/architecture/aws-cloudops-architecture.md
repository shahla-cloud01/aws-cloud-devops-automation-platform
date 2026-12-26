
# AWS Cloud & DevOps Automation Platform

## Architecture Overview

This project demonstrates an AWS-based cloud infrastructure with automated deployment, monitoring, storage, and database services.

### AWS Architecture Diagram

```mermaid
flowchart TB
    U[Internet Users] --> ALB[Application Load Balancer]
    ALB --> TG[Target Group]
    TG --> EC2[EC2 Instance]
    EC2 --> AP[Apache Web Server]

    subgraph VPC["AWS VPC - 10.20.0.0/16"]
        subgraph PUB["Public Subnets"]
            ALB
            EC2
        end
        subgraph PRIV["Private Subnets"]
            RDS[(Amazon RDS MySQL)]
        end
    end

    GH[GitHub Repository] --> J[Jenkins Pipeline]
    J --> CLI[AWS CLI]
    CLI --> SSM[AWS Systems Manager]
    SSM --> EC2

    GH --> CP[AWS CodePipeline]
    CP --> CB[AWS CodeBuild]
    CB --> P[Deploy Stage Pending]

    EC2 --> CW[CloudWatch Monitoring]
    CW --> SNS[Amazon SNS Alerts]
    S3[Amazon S3] --> CF[AWS CloudFormation]
    L[AWS Lambda] -.-> EB[EventBridge - Disabled]
```

## AWS Region

Asia Pacific (Mumbai) - `ap-south-1`

## Project Components

| Category | AWS Services | Status |
|---|---|---|
| Networking | VPC, Public and Private Subnets, Internet Gateway, Route Tables | Implemented |
| Compute | Amazon EC2 | Running |
| Load Balancing | Application Load Balancer, Target Group | Active / Healthy |
| Auto Scaling | Auto Scaling Group | Configured |
| Storage | Amazon S3 | Available |
| Database | Amazon RDS MySQL | Available |
| Infrastructure as Code | AWS CloudFormation | Stack Created |
| CI/CD | Jenkins, AWS CodePipeline, CodeBuild | Partially Implemented |
| Monitoring | CloudWatch, SNS | Configured |
| Auditing | CloudTrail Event History | Checked |
| Automation | Lambda, EventBridge | Lambda Tested; EventBridge Disabled |
| Deployment | AWS Systems Manager (SSM) | Jenkins Deployment Successful |

## Deployment Workflows

### Jenkins Deployment

GitHub → Jenkins → AWS CLI → AWS Systems Manager → EC2 → Apache

**Deployment Result: SUCCESS**

### AWS Native CI/CD

GitHub → CodePipeline → CodeBuild → Deployment

- CodeBuild validation: Successful
- CodePipeline Source: Configured
- CodePipeline Build: Successful
- Deployment stage: Pending due to AWS account subscription requirement

## Monitoring and Security

- CloudWatch EC2 CPU utilization alarm configured.
- SNS email notification subscription confirmed.
- IAM role configured for EC2.
- Security groups configured for network access.
- RDS public access disabled.
- HTTPS is not configured yet.
- EventBridge automation rule is currently disabled.

## Project Status

Core AWS infrastructure implemented. Jenkins-based deployment to EC2 completed successfully. AWS CodePipeline deployment stage remains pending.

## Repository

[View AWS Cloud & DevOps Automation Platform](https://github.com/shahla-cloud01/aws-cloud-devops-automation-platform)
